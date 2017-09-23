From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 05:43:12 +0000
Message-ID: <29290.c331612554@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331612554
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> launch into xterm

I keep getting a bit confused, you mean launched into X right? Because xterm is the terminal emulator. But anyways, so if packagekit is related to gnome, but if the issue still happens with just:

``` nix
{
  services.xserver = {
    enable = true;
    layout = "us";
  };
}
```

which should not be using gnome at all, then packagekit should not be the cause to your freezing problem.

> Fwiw, the issue I linked to above

Oh right I missed this :see_no_evil:, so packagekit does have a Nix backend. So I guess to disable it you could also try:

``` nix
{
  nixpkgs.config.packageOverrides = pkgs: {
    packagekit = pkgs.packagekitoverride {
      enableNixBackend = false;
    };
  };
}
```

> Now that I'm starting to realize commenting things out and then rebuilding often doesn't delete everything they've installed I wonder if that could be it.

I'm assuming you're referring to unused `/nix/store` paths? (i.e. the garbage that can be collected with `nix-collect-garbage`.) That shouldn't be an issue at all. In fact, this not being an issue is like the whole point of declarative configuration. :stuck_out_tongue:
