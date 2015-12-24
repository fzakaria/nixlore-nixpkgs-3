From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos module system: enhance type-checking
Date: Thu, 24 Dec 2015 13:04:01 +0000
Message-ID: <11866.c167107201@nixpkgs.nixlore.dev>
In-Reply-To: <11866@nixpkgs.nixlore.dev>
References: <11866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11866#issuecomment-167107201
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split this commit in multiple branches, one for fixing the current tree, one for adding a warning for the lack of types.

Also note that the current commit add a lot of code into the evaluation of every option while not giving any value at the evaluation, but only at the execution of the `nixos-typecheck` command.  What you can do instead, is to collect all option declarations and check if they have a defined `type` attribute.  

Have a look at how we generate the documentation, we collect the list of option declarations to inject, the name of the type in the documentation.
