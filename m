From: "rdnetto" <rdnetto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avr/pgmspace.h: No such file or directory
Date: Sat, 17 Mar 2018 06:25:48 +0000
Message-ID: <30249.c373898118@nixpkgs.nixlore.dev>
In-Reply-To: <30249@nixpkgs.nixlore.dev>
References: <30249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30249#issuecomment-373898118
X-GitHub-Login: rdnetto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem, and was able to work around it by copying the approached used [here](https://github.com/qmk/qmk_firmware/blob/master/shell.nix) to my own project.

I suspect this happens because `avr-gcc` is a direct symlink to the executable, instead of using the `cc-wrapper` script like `gcc` does. I had a go at getting avr-gcc to use it, but unfortunately I'm not familiar enough with Nix to get it working.
