From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules/virtualisation/qemu-vm: always enable serial console
Date: Sat, 05 May 2018 18:46:51 +0000
Message-ID: <40004.c386826741@nixpkgs.nixlore.dev>
In-Reply-To: <40004@nixpkgs.nixlore.dev>
References: <40004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40004#issuecomment-386826741
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This explains it. Thanks!

Additionally, I misread `stage-1-init.sh` - code using `/dev/${console}` lives inside a `fail()` function, and in almost all cases, the `console` variable already mirrors the preferred console when being called - with the exception of a `boot.debug1` or `debug1` passed via cmdline before the `console=` parameters.
