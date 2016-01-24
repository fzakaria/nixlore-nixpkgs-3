From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea: fix problems with openjdk8
Date: Sun, 24 Jan 2016 10:52:16 +0000
Message-ID: <12568.c174278619@nixpkgs.nixlore.dev>
In-Reply-To: <12568@nixpkgs.nixlore.dev>
References: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-174278619
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the snippet!  However `.overrideDerivation (attrs: { oraclejdk8 = jdk; })` does not seem to work on current unstable (i.e. before the merge), I keep getting the following error:

```
error: Package ‘oraclejdk-8u71’ in ‘/nix/store/p3d1b9y4p2gpaggqpj61qrvg0jfqz5f4-nixos-16.03pre75768.421989f/nixos/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix:64’ has an unfree license (‘unfree’), refusing to evaluate.
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

With current master, I guess one should override the `jdk` attribute instead?  Mmmh, I just tried it with `jdk = openjdk7` and it wants to build both openjdk7 and openjdk8...
