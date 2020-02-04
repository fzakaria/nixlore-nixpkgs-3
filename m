From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB silently generates wrong config (cryptsetup default is now LUKS2)
Date: Tue, 04 Feb 2020 00:46:59 +0000
Message-ID: <65375.c581689670@nixpkgs.nixlore.dev>
In-Reply-To: <65375@nixpkgs.nixlore.dev>
References: <65375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65375#issuecomment-581689670
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the patch notes, LUKS2 support is only partial still:
> Note though that in the current version, only the PBKDF2 key derival function is supported. 

While I believe the default key derival function for LUKS2 is argon2.

So a warning would still be prudent if an unsupported configuration is detected. (Hi, I also wasted several hours until finding this issue. :upside_down_face: )
