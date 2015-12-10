From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Thu, 10 Dec 2015 16:06:33 +0000
Message-ID: <11559.c163671578@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-163671578
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildFHSUserEnv basically does the unshare + chroot that I was talking about, not sure if the ChrootEnv is even needed anymore.
The only drawback of using ruby ~~is that it probably leaks file descriptors~~ (here would be a potential fix: https://github.com/NixOS/nixpkgs/pull/11602 )
