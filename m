From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/etc` handling (`overlayfs`, with case study on a non-NixOS Nix-based system)
Date: Tue, 21 Aug 2018 14:08:33 +0000
Message-ID: <24967.c414687238@nixpkgs.nixlore.dev>
In-Reply-To: <24967@nixpkgs.nixlore.dev>
References: <24967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24967#issuecomment-414687238
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After various experiments (and sometimes issues) I decided that thw way I personally want to go is fully read-only `/etc/` with symlinks to mutable paths when needed, and with a separate helper for `passwd` manipulation.
