From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSChrootEnv requires root, possibly unnecessarily
Date: Wed, 09 Dec 2015 17:51:46 +0000
Message-ID: <11559.c163338325@nixpkgs.nixlore.dev>
In-Reply-To: <11559@nixpkgs.nixlore.dev>
References: <11559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11559#issuecomment-163338325
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be possible to use `unshare --mount --map-root-user` and then run `chroot` in it
