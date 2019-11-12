From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 3.10.0 -> 3.11.0, fix build
Date: Tue, 12 Nov 2019 00:09:51 +0000
Message-ID: <73164.c552674869@nixpkgs.nixlore.dev>
In-Reply-To: <73164@nixpkgs.nixlore.dev>
References: <73164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73164#issuecomment-552674869
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have build problems again:
> 
> ```makefile
> make[1]: *** No rule to make target 'libyara/.libs/libyara.a', needed by 'yara'.  Stop.
> make[1]: Leaving directory '/build/source'
> make: *** [Makefile:1062: all-recursive] Error 1
> ```
> 
> I could use the patch that was used before, but I don’t think this is the best idea based on this issue: [out-of-bounds read, write in yr_execute_code](https://github.com/VirusTotal/yara/issues/891).
> 
> What are some ideas for update this package?

You could reuse the patch, but I think this would be simpler 
* https://github.com/worldofpeace/nixpkgs/commit/7d0dd7b779993c780ae9723bcc601f56e32e4968

and hopefully upstream can fix https://github.com/VirusTotal/yara/issues/1036.
