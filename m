From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.elpi: 1.10.2 -> 1.11.0
Date: Wed, 20 May 2020 12:10:05 +0000
Message-ID: <87711.c631433980@nixpkgs.nixlore.dev>
In-Reply-To: <87711@nixpkgs.nixlore.dev>
References: <87711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87711#issuecomment-631433980
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CohenCyril I recommend fetching the dune-release tarball, i.e. something like
```nix
{
  src = fetchzip {
    url = "https://github.com/LPCIC/elpi/releases/download/v${version}/elpi-v${version}.tbz";
    sha256 = "15hamy9ifr05kczadwh3yj2gmr12a9z1jwppmp5yrns0vykjbj76";
}
```

so that `elpi -version` works correctly.

It's also a bit depressing that this PR has to move away from using `buildDunePackage`, with all the complexity that calling `mkDerivation` directly entails.
