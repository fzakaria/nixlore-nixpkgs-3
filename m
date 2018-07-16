From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build octave with glpk
Date: Mon, 16 Jul 2018 10:02:51 +0000
Message-ID: <43585.c405200605@nixpkgs.nixlore.dev>
In-Reply-To: <43585@nixpkgs.nixlore.dev>
References: <43585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43585#issuecomment-405200605
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nickbeljaev

By default, octave is built without glpk. To have it, you have to override octave (see [the manual](https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides)), or use `octaveFull`.

If you want to just activate glpk, you could use this in `~/.config/nixpkgs/config.nix`:

```nix
{
  packageOverrides = pkgs: rec {
    octave = pkgs.octave.override { glpk = pkgs.glpk; };
  };
}
```
