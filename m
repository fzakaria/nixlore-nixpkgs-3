From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Useless warnings like File format not recognized
Date: Sat, 05 Sep 2015 20:03:21 +0000
Message-ID: <7166.c137989997@nixpkgs.nixlore.dev>
In-Reply-To: <7166@nixpkgs.nixlore.dev>
References: <7166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7166#issuecomment-137989997
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you could relatively easily read the first 4/4/2 bytes in bash and look for ELF/Mach-O/PE header:
```
read -n 4 magic </bin/sh
test "$magic" = $'\x7fELF'; echo $? # prints 0
```
That shouldn't be too ugly... except maybe `.a` archives need stripping as well :/
