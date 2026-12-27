From: "gabrielaguiar96" <gabrielaguiar96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xone: 0.5.8 -> 0.6.0
Date: Sun, 27 Dec 2026 11:36:15 +0000
Message-ID: <606604.c8119355551@nixpkgs.nixlore.dev>
In-Reply-To: <606604@nixpkgs.nixlore.dev>
References: <606604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606604#issuecomment-8119355551
X-GitHub-Login: gabrielaguiar96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227113615.zxX3oy7EnddfWojCzUMPPeXkJuvIEIfJxGlakQ4Zp78@z>

I help maintain xone. Could this go straight to 0.6.1? It fixes a [regression in 0.6.0](https://github.com/dlundqvist/xone/releases/tag/v0.6.1): with the first-generation adapter (`045e:02e6`), paired controllers didn't reconnect after a reboot.

```nix
version = "0.6.1";
hash = "sha256-fSxR+lW9yH1CElmBn95wKSxJcXIxQgpsTzxrglc09rU=";
```

I calculated the hash from the tag with a script that also gives the right hashes for 0.5.8 and 0.6.0, but I haven't built the Nix package.

Updating to 0.6.0 or later also fixes `linuxKernel.packages.linux_7_4.xone`: 0.5.8 [doesn't build](https://hydra.nixos.org/build/358253379) on Linux 7.4, which removed `snd_card_free_on_error()`.
