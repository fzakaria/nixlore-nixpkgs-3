From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] {python{Full,Packages},pypyPackages}: move unversioned aliases to aliases.nix
Date: Sun, 12 Jan 2020 01:09:17 +0000
Message-ID: <77535.c573369915@nixpkgs.nixlore.dev>
In-Reply-To: <77535@nixpkgs.nixlore.dev>
References: <77535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77535#issuecomment-573369915
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above ~180 package updates were done with this in one terminal:

`while true; do sed -ie 's/python/python2/g' $(nix-env -f . -qaP --no-name --out-path --arg config '{ allowAliases = false; }' 2>&1 | tee /dev/stderr | head -n1 | cut -d' ' -f5  | cut -d: -f1); sleep 1; done`

and me committing its changes in another terminal, note not all changes are good, so don't just blindly commit. you have to edit patches.

`for f in $(git status | grep "modified:" | cut -d' ' -f4); do echo "$f"; git add -ip "$f"; echo -n "package name? "; read pname; git commit -m "$pname: python -> python2"; done`
