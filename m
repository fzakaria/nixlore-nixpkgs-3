From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option is already decklared
Date: Mon, 30 Sep 2019 10:02:51 +0000
Message-ID: <69913.c536493848@nixpkgs.nixlore.dev>
In-Reply-To: <69913@nixpkgs.nixlore.dev>
References: <69913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69913#issuecomment-536493848
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `promptInit` option has the `types.lines` type which means that multiple configurations can assign values and those will be concatenated in the end. If you want to ensure that your config actually overrides `PS1`, you may want to use `mkAfter`:

``` nix
{ lib, ... }:
{
  programs.bash.promptInit = lib.mkAfter '' 
    export PS1='...'
  '';
}
```

It's also possible to completely override an option value using `mkForce`:

``` nix
{ lib, ... }:
{
  programs.bash.promptInit = lib.mkForce ''
    # now everything else will be discarded.
    export PS1='...'
  '';
}
```

Apart from that I'd recommend to take a closer look at the resources from the following Discourse thread to get a more detailed explanation of the module system: https://discourse.nixos.org/t/best-resources-for-learning-about-the-nixos-module-system/1177/4
