From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Tue, 18 Feb 2020 18:15:34 +0000
Message-ID: <76653.c587600496@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-587600496
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I would install the experimental version of agda stdlib: Create `~/.config/nixpkgs/overlays/agda-latest.nix` with
```
self: super: {
  agda = super.agda.overrideScope' (aself: asuper: {
    standard-library = asuper.standard-library.overrideAttrs (old: {
      version = "experimental";
      src = super.fetchFromGitHub {
        owner = "agda";
        repo = "agda-stdlib";
        rev = "6ce46df6773d0e996894498e5d3280dfd72cb947";
        sha256 = "0rkb1x2h8z1v3n350pjlb15qyf9iw4qhwnpanbyvzhvd59qly1gz";
      };
    });
  });
}
```
This seems like an "easy override" to me, in that it's exactly the same structure that I use for overrides inside other scopes like `xorg` and `gnome3`.
