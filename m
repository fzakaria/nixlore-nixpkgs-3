From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building mesa 12.0
Date: Tue, 02 Aug 2016 07:22:46 +0000
Message-ID: <17442.c236822943@nixpkgs.nixlore.dev>
In-Reply-To: <17442@nixpkgs.nixlore.dev>
References: <17442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17442#issuecomment-236822943
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you added both the interpreter and the module, the interpreter doesn't know where the module is. Typically we solve this by adding the path to the module to `PYTHONPATH`.

In my opinion a nicer solution is to add to `buildInputs` the following
`(python.withPackages (ps: [ps.Mako]))`

This builds an environment where the interpreter can find the modules that are specified, in this case only Mako and dependencies. I've tested this approach and it works and Mesa builds successfully.
