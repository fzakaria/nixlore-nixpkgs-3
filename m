From: "bugeats" <bugeats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Fri, 26 Aug 2022 18:30:00 +0000
Message-ID: <35387.c1228797671@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-1228797671
X-GitHub-Login: bugeats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This line probably needs to be changed

I mean, yes, maybe? The way I read this particular script is that it will work fine in NixOS just as long as the call to `ldconfig -p` doesn't return an error. I suspect it's the same for all the other external projects mentioned in this issue. 

FWIW, I think that @abbradar had the right idea. An empty `ld.so.cache` should do the trick. I also think it's arguable the semantically correct thing to do. In the context of NixOS, all cache queries should be misses.
