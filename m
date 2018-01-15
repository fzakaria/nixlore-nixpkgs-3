From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Mon, 15 Jan 2018 12:05:13 +0000
Message-ID: <33852.c357664501@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-357664501
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your log shows download of https://cache.nixos.org/nar/0cwxmyjyh1cr3xss6dqsrpmhcmwk89p4zkr59jpdsll7lz52k8p8.nar.xz and that does seem to work OK itself.  I would suspect some transient network error.  On my side `nix-build` on the very same python path does respect `--fallback` and retries from source (I disconnected network so it couldn't download the binary directly).
