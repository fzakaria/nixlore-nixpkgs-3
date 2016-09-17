From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Do not check for duplicated devices in mirroredBoots on UEFI
Date: Sat, 17 Sep 2016 17:21:56 +0000
Message-ID: <18625.c247791291@nixpkgs.nixlore.dev>
In-Reply-To: <18625@nixpkgs.nixlore.dev>
References: <18625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18625#issuecomment-247791291
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, `install-grub.pl` is invoked every time, but it detects if any parameters changed and then proceeds on re-generating the stuff on the ESP partition (check `readGrubState`).
