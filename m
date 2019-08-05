From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser doesn't start
Date: Mon, 05 Aug 2019 08:01:53 +0000
Message-ID: <65290.c518129742@nixpkgs.nixlore.dev>
In-Reply-To: <65290@nixpkgs.nixlore.dev>
References: <65290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65290#issuecomment-518129742
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know a way to work around this bug, and get a working Qutebrowser, without having to compile it?

You can install a qutebrowser version from an old nixpkgs revision to your user profile. 
If you have cloned nixpkgs somewhere:
```
git checkout 2b28e4c~1 # one revision before it broke
nix-build . -A qutebrowser
nix-env -i result/
```
