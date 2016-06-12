From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.8 -> 1.9
Date: Sun, 12 Jun 2016 14:25:26 +0000
Message-ID: <16160.c225437882@nixpkgs.nixlore.dev>
In-Reply-To: <16160@nixpkgs.nixlore.dev>
References: <16160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16160#issuecomment-225437882
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If at all possible, prefer fetching patches instead of committing them to the nixpkgs repository. Typically, you'll see constructs like

``` nix
stdenv.mkDerivation rec {
  # ...
  patches = [ (fetchurl { url = "https://example.com/awesome.patch"; sha256 = ""; }) ];
}
```
