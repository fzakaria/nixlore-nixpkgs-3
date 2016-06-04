From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress expression should set `dontPatchELF = true`
Date: Sat, 04 Jun 2016 16:34:25 +0000
Message-ID: <15969.c223765046@nixpkgs.nixlore.dev>
In-Reply-To: <15969@nixpkgs.nixlore.dev>
References: <15969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15969#issuecomment-223765046
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, why can it be a problem?

I've had problems in the past when I am appending to the RPATH and the pre-built binary has RPATH entries which are not "needed," but used to `dlopen` things at runtime, but if you are just doing `--set-rpath` anyway, I suppose it is fine.
