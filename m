From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Mon, 24 Feb 2020 00:06:01 +0000
Message-ID: <80808.c590133063@nixpkgs.nixlore.dev>
In-Reply-To: <80808@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#issuecomment-590133063
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i would do:
```
$nix-shell ./nixpkgs/default.nix -A python3Packages.lazr-restfulclient
[nixshell] $ python
>>> import lazr
>>> lazr
```
it should show you the file it imported (if there is one), this file will need to be removed for the pep420 namespacing to work correctly

it will say something like `<namespace>` if it loaded correctly
