From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Emacs packages
Date: Thu, 17 Dec 2015 23:26:06 +0000
Message-ID: <11750.c165614279@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750#issuecomment-165614279
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your example is not quite right, it should be
> 
> ```
> let em = emacsPackagesNg.override (super: self: { 
>       emacs = super.emacs.override { withX = false; };
>       foo = self.melpaPackages.foo;
>     });
> in em.emacsWithPackages (p: with p; [ foo ])
> ```
> 
> ...

I just modified your code above, but the super-way is even better. Will
test tomorrow, I hope.
