From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 14:05:42 +0000
Message-ID: <28228.c322044185@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322044185
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments!

> I do not like the idea of ~/.config/nixpkgs/overlay.nix , as this defeat the purpose of having overlays.

Could you expand on this comment a bit? I don't quite understand how it defeats the point of having overlays.

To guess a bit: currently the selection of which overlays to use is implicit in the filesystem, rather than explicit in the config (except in NixOS). This means that you can alter which overlays you use without having to change your configuration.

The alternative is to configure the list of overlays explicitly (like in NixOS). Personally, I prefer this approach, but I can see the attraction of the implicit version. It's also more consistent with `config.nix` - the configuration is just a file.

However, this PR merely adds the *option* of providing the overlays explicitly, you can still use a directory if you want. The use cases that I mentioned seem to mostly bother people who want to be explicit about everything (like me!).

> NixOS gives you the ability to set the environment variable, thus you could technically define from NixOS the NIX_PATH environment variable with the extra overlays.

Firstly, without the ability to set `<nixpkgs-overlays>` to a file this solves only the second use-case, not the first.

Secondly, I think there are actually three logically distinct ways of setting things. Let's compare with `config.nix`:
- For the NixOS system Nixpkgs: `nixpkgs.config`
- For the user Nixpkgs: `~/.config/nixpkgs/config.nix`
- For the user NIxpkgs of all users of a NixOS system, by the globally set `NIXPKGS_CONFIG` variable (set to `/etc/nix/nixpkgs-config.nix`).
    - Note that I think this should be like `<nixpkgs-overlays>` and come from `NIX_PATH` instead, see https://github.com/NixOS/nixpkgs/issues/28085.

This gives you a couple of options to solve the second use case for `config.nix`:
- Use one file for `config.nix` and then either:
    - Symlink it to `~/.config/nixpkgs/config.nix`; or
    - Symlink it to `/etc/nix/nixpkgs-config.nix`.

Now, I don't think that either of these is obviously superior to the other. The former will work also on non-NixOS systems, but the latter will work for all users. So I think there's a case for supporting both.

Setting `NIX_PATH` on NixOS to include `<nixpkgs-overlays>` would let us use the second approach, which I'm in favour of, but I think it's worth having both.

> Other proposal ....

I think this would work, but I'm not a huge fan, since (among other things) it makes the types of overlays files more complex. We would also need to carefully specify how the "flattening" takes place.

I think I might understand better if I understood why you don't like the file-based approach :)
