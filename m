From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: Add pkcs11 support for ssh agent
Date: Sun, 04 Nov 2018 16:19:39 +0000
Message-ID: <49755.c435683172@nixpkgs.nixlore.dev>
In-Reply-To: <49755@nixpkgs.nixlore.dev>
References: <49755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49755#issuecomment-435683172
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried that before,  but `ssh-agent` actually ignores any value set in `PKCS11Provider`, and also ignores the `AddKeysToAgent` option.   simply typing `ssh-add` without the `-s <path>` ignores `PKCS11Provider` setting.

You either set `PKCS11Provider` and provide the pin every time you type `ssh`,
or you   type `ssh-add -s /run/current-system/sw/lib/opensc.so` once every session, and `ssh` finds it automatically.

The two components are not tightly integrated. This has been an open bug for 2 years already unfortunately. http://lists.mindrot.org/pipermail/openssh-bugs/2016-October/016961.html
