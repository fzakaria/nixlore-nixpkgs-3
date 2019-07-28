From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 19:31:11 +0000
Message-ID: <64047.c515788594@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-515788594
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @veprbl I'm trying to enable tests but working on it is really frustrating when a failure in the test phase fails the whole derivation and I have to wait an hour for the next cycle. 

`nix-shell ./path/to/nixpkgs/default.nix -A pythonPackage.wxPython` will probably your best bet, you will be loaded into a similar environment as when the package builds, I don't remember if checkInputs all get inserted. If you have the source checked out locally, then you can iterate within that shell.
 
> Edit: meanwhile I worked around this by using nix-shell.

Was just making sure :)

Another option would be to make 2 derivations, one for the building the initial package, then another that imports that package and runs the tests
