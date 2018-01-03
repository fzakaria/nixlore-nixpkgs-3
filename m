From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Wed, 03 Jan 2018 12:05:38 +0000
Message-ID: <33218.c354996859@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-354996859
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Yes. I know that NixOS disables lookup in /usr/lib for libraries. Can we reenable it? Or can steam environment have a special version of glibc that does lookup in /usr/lib?

My reasoning is that the more different our chroot environment is from ubuntu's the more problems we have. Having regular /usr/lib and having glibc searching there is a important step for compatibility. (You see what gamedev tycoon does with libudev. Who the hell knows what other games do.)
