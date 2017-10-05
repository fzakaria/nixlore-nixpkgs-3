From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Thu, 05 Oct 2017 03:05:30 +0000
Message-ID: <29558.c334346146@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-334346146
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the problem is that when compiling from source rather than an archive, fcitx tries to download some files which it can't when curl is not available https://github.com/fcitx/fcitx/issues/367#event-1277674192.
Adding curl to nativeBuildInputs fixes it in nix-shell. When using nix-build, curl fails to find the certificates though https://github.com/NixOS/nixpkgs/issues/13744
