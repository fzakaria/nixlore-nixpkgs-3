From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Wed, 08 Nov 2017 17:44:42 +0000
Message-ID: <30284.rc149744003@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc149315264@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc149315264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r149744003
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,28 +35,56 @@ let
> [...]
> -    
> +
>      #                                                                             #
>      ############### ↑ Nix hook for sourcing /etc/fish/config.fish ↑ ###############
>    '';
>  
> +
> +  nixEnvironmentSetupScriptPrefix = "@NIX_STORE@/../var/nix/profiles/default/etc/profile.d";

Well, NixOS isn't a distinct platform from Linux in Nixpkgs, right? There's the additional problem that on macOS, either can appear. With a plain Nix install on macOS, we'll have the `profile.d/nix.sh` script, but if one is using nix-darwin, they'll also have a module system like on NixOS, and we should prefer its config. If on that platform we always read the `nix.sh` file, things controlled in `setEnvironment` (like the environment variables relating to whether and where to find the Nix daemon) will be ignored.

The idea of this PR is to pull a small part of the NixOS Fish initialization process, namely the part that makes Nix-installed binaries usable by Fish config snippets in `~/.config/fish/conf.d` and `$__fish_sysconfdir/conf.d`, out into Nixpkgs so that it will be usable outside of NixOS. The other bit, discussed in the thread above, is in part just a consequence of moving that code into Nixpkgs and in part an effort to make sure that with these changes Fish does not become less functional/compatible on NixOS OOTB than it is on non-NixOS.
