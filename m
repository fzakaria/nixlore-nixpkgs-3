From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: use `paxmark m` to fix Dropbox when grsecurity enabled
Date: Sun, 29 Jan 2017 23:30:57 +0000
Message-ID: <22245.c275955413@nixpkgs.nixlore.dev>
In-Reply-To: <22245@nixpkgs.nixlore.dev>
References: <22245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22245#issuecomment-275955413
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it sets some PaX flag so that the memory protections are disabled and Dropbox can run. I don't know how it does that; I was under the impression that requires root permission. I guess `paxmark` is part of `stdenv`; to be honest, I just ran `grep -R paxmark` over `nixpkgs` and saw that lots of packages were using it without extra dependencies! 😁
