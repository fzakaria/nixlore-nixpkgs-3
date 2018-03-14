From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.nevow: fix build, 0.14.2->0.14.3
Date: Wed, 14 Mar 2018 16:12:44 +0000
Message-ID: <36944.c373080095@nixpkgs.nixlore.dev>
In-Reply-To: <36944@nixpkgs.nixlore.dev>
References: <36944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36944#issuecomment-373080095
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like
```
checkPhase = ''
  trial formless nevow
'';
```
makes the tests work.
I'd also ask you to move the expression to a dedicated directory in pkgs/development/python-modules.
