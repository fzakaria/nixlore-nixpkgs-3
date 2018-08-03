From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ohMyZsh: allow multiple derivations in `ZSH_CUSTOM`
Date: Fri, 03 Aug 2018 22:56:07 +0000
Message-ID: <43282.c410396365@nixpkgs.nixlore.dev>
In-Reply-To: <43282@nixpkgs.nixlore.dev>
References: <43282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43282#issuecomment-410396365
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but I still don't think that's quiet right. (Asking because I'm not entirely sure:) So oh-my-zsh expects `ZSH_CUSTOM` to be set to a folder, containing subfolders for `themes` and `completions`. In `completions` there will be files like `_foo` for a completion for command `foo`, this is entirely usable with zsh and doesn't require oh-my-zsh and seems to be entirely what the `$out/share/zsh/site-functions` folder is dedicated for. In `themes` there seem to be themes also usable entirely by zsh itself, no oh-my-zsh needed, but there doesn't seem to be a dedicated folder for this. Is this correct?

If that's the case, then I suggest to dedicate a new folder `$out/share/zsh/themes` for zsh themes and make theme packages install stuff there (and potentially make it backwards compatible). Creating the zsh custom package can then look like this:

```nix
linkFarm "oh-my-zsh-custom" [
  {
    name = "themes";
    path = "${buildEnv {
      name = "oh-my-zsh-themes";
      paths = [ customPkgs ];
      pathsToLink = "/share/zsh/themes";
    }}/share/zsh/themes";
  }
  {
    name = "completions";
    path = "${buildEnv {
      name = "oh-my-zsh-completions";
      paths = [ customPkgs ];
      pathsToLink = "/share/zsh/site-functions";
    }}/share/zsh/site-functions";
  }
]
```

And a thing about the current state: `{pre,post}Install` hooks are usually not ran manually if not needed. I'm not exactly sure why, but almost aren't any derivations doing this in nixpkgs.
