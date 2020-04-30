From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: default boot entry ignored with systemd v245
Date: Thu, 30 Apr 2020 23:14:06 +0000
Message-ID: <86422.c622168002@nixpkgs.nixlore.dev>
In-Reply-To: <86422@nixpkgs.nixlore.dev>
References: <86422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86422#issuecomment-622168002
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is definitely a problem - currently, all fresh installations with systemd 245 won't have a working default selection, and if we update with above patch, all existing ones will break. 

I don't think upstream will revert the change either - it has been in their codebase since November 2019.

We could add some code to `systemd-boot-builder.py` that compares ${systemd}/lib/systemd/boot/efi/systemd-boot[x64,aa64].efi with what's in `/boot` and invokes `bootctl update` if it differs to always update bootctl - @aszlig @Mic92, what do you think?
