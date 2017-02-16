From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: i3lock/xlockmore can no longer verify my password through PAM
Date: Thu, 16 Feb 2017 14:39:30 +0000
Message-ID: <22862.c280347502@nixpkgs.nixlore.dev>
In-Reply-To: <22862@nixpkgs.nixlore.dev>
References: <22862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22862#issuecomment-280347502
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an out-of-sync update (fresh `i3lock`, old system) after the #16654 merge.

What does `stat "$(readlink -f  "$(nix-build --no-out-link '<nixpkgs>' -A pam)"/bin/unix_chkpwd)"` print?
