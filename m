From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Mon, 07 Sep 2015 15:25:21 +0000
Message-ID: <9656.c138325034@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-138325034
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other programs call PAM which calls pam_unix which calls unix_chkpwd which is [setuid root](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix#L449). And, surprise surprise, if your account is not provided by pam_unix but instead by some other PAM module, you have to make the screen locker setuid.
