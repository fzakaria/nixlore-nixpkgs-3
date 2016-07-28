From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Thu, 28 Jul 2016 14:09:12 +0000
Message-ID: <10597.c235905333@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-235905333
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp Such approach definitely would make sense as well. 

I suppose with `tokenize` we could get a long way in converting all `import ...` and `from ... import ...` statements. However, how should we deal with code that itself uses `importlib`? This might work just fine, I don't know. I guess best would be to make an experiment; implement the proposed change and see how it works :-)
