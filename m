From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: mirroring is bad
Date: Wed, 23 Sep 2015 21:09:51 +0000
Message-ID: <10026.c142729561@nixpkgs.nixlore.dev>
In-Reply-To: <10026@nixpkgs.nixlore.dev>
References: <10026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10026#issuecomment-142729561
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was giving me "Access denied", a little investigation revealed that some DOS protection mechanism on the servers was getting in my way. It's also weird that the two mirrors I tried had that exact behavior. Probably some default configuration on their FTP servers.

Giving `-j 1`(`build-max-jobs`) fixed the problem. 

This is rather annoying that increasing `build-max-jobs` breaks something irrelevant like this, probably an option like "max. number of parallel requests per host"  would be useful, but given the current implementation this is pretty hard to implement(I think).

I'm closing this issue, thanks @peti .
