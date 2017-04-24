From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 24 Apr 2017 21:36:29 +0000
Message-ID: <24314.c296829384@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-296829384
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 , @jgillich 

Handling fish configuration in NixOS using the `tee` command and string interpolation in a NixOS-specific way seems to me to be not great. I'm working out doing it in a better way right now, but I'm still experimenting, which is why I haven't cherry-picked those changes over from my experimental branch just yet. But here's the state of the union:

Here's the state of the union:

I don't love this way of putting the config files together either, but changing it for this update seems out of scope. I'm working on other changes [right now](https://github.com/therealpxc/nixpkgs/commit/dba561dab32c391e5ed7429ae03830d8835daa8f) on my [messy, personal Nixpkgs branch](https://github.com/therealpxc/nixpkgs). I'd like to see those changes merged eventually some day soon too, but the basic idea is using Nix to represent a complete fish configuration (completions folder with files, snippets folder with files, functions folder with files, main config file, etc.) through buildEnv. Those fish-config paths in the Nix store can then be used in the following ways (1-3 are the important ones imo)

1. To specify a fish-config at build time to compile a particular configuration in with fish
    - note: currently fish on Nixpkgs is compiled to read all the same files as a fish-config represents from $out/etc where $out is the final store path of the fish package being built. All this integration would do is generate those files through the mechanisms used to generate a fish-config, then link them in. So right now we're building fishes that read from configs we can't specify through Nix. This would give us more flexibility for defining custom fish packages and not necessarily add anything to the binary caches.
2. To manage layered fish configurations by installing fish-configs to Nix profiles
    - note: to implement this, all we have to do is patch $__fish_datadir/config.fish ($out/share/config.fish in the fish package) to inject the appropriate sections of fish-config paths into wherever they are usually read. So snippets, for example, will be read from the paths in the list
      - `~/.config/fish/conf.d`
      - `/nix/var/nix/profiles/per-user/(whoami)/profile/etc/fish/conf.d` or `~/.nix-profile/etc/fish/conf.d`
      - `/nix/var/nix/profiles/default/etc/fish/conf.d`
      - `/nix/var/nix/profiles/system/etc/fish/conf.d`
    - Practically, this just means inserting a few entries in an array during fish initialization. Fish already includes platform-specific initialization hooks, and upstream fish developers have expressed (vaguely; I think we'd still owe them a working example and a clear, concise account of the motivations) a willingness to make Fish similarly Nix-aware upstream, so if the Nix community thinks this is a sound way to handle things, I'd like to see it integrated into fish and then we won't have to modify our fish packages to get fish to read from Nix profiles.
3. Have NixOS accommodate all fish configuration options by passing through its options to generate an appropriate fish-config, then simply adding it to environment.systemPackages. This gives Nix and NixOS users identical syntax and behavior for declaratively configuring fish through Nix. 
4. Eventually fish-config can be enhanced to handle oh-my-fish and other fish framework packages and their system dependencies.
5. With further enhancements, one can use a modified fish-config to build a special fish package which doesn't read from /etc, /home, or anywhere not built-in to produce robust/portable fish scripts which install their own dependencies through Nix, use a fixed version of fish, and never access outside paths. (With an extended version of the same tricks necessary to prevent shell initialization breakage when user snippets depend on programs installed to Nix profile paths, this can be done so that all portable fish scripts which rely on the same upstream fish version can rely on a common package for fish, no rebuilding just to change the config)

I'm currently working on a solution that does all of that, and in doing it I'm generating the configuration files in a more Nix-native way (using builtins for writing files and so on, then pulling them all together with buildEnv) than using bash/tee hacks in a postPatchPhase). Right now I am testing to make sure that I generate those fish-config environments correctly, and I think that part is done except for oh-my-fish support (which I'll add later) but I haven't switched the fish package over to using them yet.

Does this seem like a reasonable approach? For users uninterested in use cases 2-4, these changes will have no effect except adding a Nix store path for the default fish configuration used in the default fish package. But that's just symlinks, it shouldn't even really take up more space.

Anyway, that effort is why I'm not super concerned about style issues related to the way config files are generated in the NixOS module for fish at this time.
