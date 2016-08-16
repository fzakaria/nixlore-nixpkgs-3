From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 15:41:06 +0000
Message-ID: <17749.c240142735@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240142735
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs Let's see how that works with @abbradar 's example. Each package would have a `PYTHONHOME` that points to itself, right. Dependencies would have to be symlinked then in `buildPythonPackage`. 

Now the user wants to add something to `PYTHONPATH` of application `a`, say a plugin which depends on `enum`. `b` also needs `enum` but is a different Python version. What will happen?
