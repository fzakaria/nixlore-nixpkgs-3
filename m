From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: Add pkcs11 support for ssh agent
Date: Sun, 04 Nov 2018 16:26:14 +0000
Message-ID: <49755.c435683710@nixpkgs.nixlore.dev>
In-Reply-To: <49755@nixpkgs.nixlore.dev>
References: <49755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49755#issuecomment-435683710
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can actually use `PKCS11Provider` without `ssh-agent` and don't even need the `-P` option for it...  but then the PIN won't be cached in `ssh-agent`. The two options are totally mutually exclusive
