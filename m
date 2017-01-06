From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpulseaudio questions
Date: Fri, 06 Jan 2017 06:21:06 +0000
Message-ID: <21701.c270840378@nixpkgs.nixlore.dev>
In-Reply-To: <21701@nixpkgs.nixlore.dev>
References: <21701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21701#issuecomment-270840378
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/21681 contains a fix for pulseaudio.

The reason you noticed the issues with the other variants is because you installed the package by name. In order for nix to find the correct name it has to evaluate each package.
I you use `-A` you can install a package by attribute name instead eg. `nix-env -iA pulseaudioFull`. This is actually quite a bit faster because nix does not evaluate all the packages in that case, but you have to know the exact attribute name.
