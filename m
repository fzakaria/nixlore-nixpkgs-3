From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.infix: init at 1.2
Date: Fri, 14 Jun 2019 00:23:29 +0000
Message-ID: <63075.c501924375@nixpkgs.nixlore.dev>
In-Reply-To: <63075@nixpkgs.nixlore.dev>
References: <63075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63075#issuecomment-501924375
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I intend to merge `pycategories` to nixpkgs and this is a dependency. I know it is unmaintained, but it works and we use it.

Ahh now I understand. Also note that it's totally acceptable to have one pr with multiple packages, i.e adding this and `pycategories`.

However I really think having this package globally available isn't a good idea. You can't submit issues upstream or submit prs (maintained fork would be needed). Especially when the author vehemently directs you not to even use it.

So what you can do is add it privately for `pycategories`, like
```nix
...

let

infix = callPackage ./infix.nix {};

in

buildPythonPackage {
...
```
