From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fails to build on release-17.09
Date: Thu, 25 Jan 2018 10:38:29 +0000
Message-ID: <34189.c360428182@nixpkgs.nixlore.dev>
In-Reply-To: <34189@nixpkgs.nixlore.dev>
References: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189#issuecomment-360428182
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau I rebased my changes to `nixpkgs` ontop of bc66772e76f. That solved the issue, but is without the `glibc` patch. If you don't have custom changes to `nixpkgs`, you can do
```
cd nixpkgs/
git remote update
git checkout bc66772e76f
nixos-rebuild switch -I nixpkgs=/path/to/nixpkgs
```
