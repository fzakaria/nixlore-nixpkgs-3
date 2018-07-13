From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashplayer: fix hashes
Date: Fri, 13 Jul 2018 14:33:27 +0000
Message-ID: <43412.c404851286@nixpkgs.nixlore.dev>
In-Reply-To: <43412@nixpkgs.nixlore.dev>
References: <43412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43412#issuecomment-404851286
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth you have to add `--flat` option when invoking `nix-hash`:

```
$ nix-hash --type sha256 --base32 flash_player_npapi_linux.x86_64.tar.gz
08z7a3m0crd9z2rp6cm9q002dpi5vphcgp0607k9wix0sr5zfvyh

$ nix-hash --type sha256 --base32 --flat flash_player_npapi_linux.x86_64.tar.gz
0331r5af4zrvwc4h7dp5qyy91dfam5z03yjggls3x04i10nz5myw
```

`fixed-output derivation produced path '/nix/store/a6cdgphvd35y5bv62ba3j7q0fwi9jgd1-flash_player_npapi_linux.x86_64.tar.gz' with sha256 hash '0331r5af4zrvwc4h7dp5qyy91dfam5z03yjggls3x04i10nz5myw' instead of the expected hash '08z7a3m0crd9z2rp6cm9q002dpi5vphcgp0607k9wix0sr5zfvyh'`
