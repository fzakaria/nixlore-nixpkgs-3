From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakounePlugins: Add 5 kakoune plugins
Date: Wed, 28 Aug 2019 13:24:46 +0000
Message-ID: <67593.rc318577710@nixpkgs.nixlore.dev>
In-Reply-To: <67593.patch.16e0743e6087@nixpkgs.nixlore.dev>
References: <67593@nixpkgs.nixlore.dev> <67593.patch.16e0743e6087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67593#discussion_r318577710
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix b/pkgs/applications/editors/kakoune/plugins/kak-fzf.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, fzf, skim, implBin ? "fzf" }:

I think this might be brittle - we might have an `implBin` attribute on `pkgs` some day, breaking this.   I've seen `config` or `configure` for this, defaulting to a map.   e.g.:

```nix
{ stdenv, fetchFromGitHub, configure ? { package = null; } }:

let fzfPackage = configure.package or fzf;
in
# ...
```

But I think there might be a cleaner idea.  Since it's already called `fzf.kak`, just allow overriding `fzf`, replacing it with `skim`:

```nix
{ stdenv, fetchFromGiHub, fzf }:


# ...
{
  # ...
  configurePhase = ''
    if [[ -x "${fzf}/bin/fzf" ]]; then
      fzfImpl='${fzf}/bin/fzf'
    else
      fzfImpl='${fzf}/bin/sk'
    fi
    substituteInPlace rc/fzf.kak \
      --replace \'fzf\' \'"$fzfImpl"\'
  '';
}
```

This would allow an overlay:
```nix
super: self: {
  kakounePackages = super.kakounePackages // {
    kak-fzf = super.kak-fzf.override { fzf = self.skim; };
  };
}
```
