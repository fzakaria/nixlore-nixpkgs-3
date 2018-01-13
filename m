From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePass does not work with TLSv1.2
Date: Sat, 13 Jan 2018 10:12:09 +0000
Message-ID: <31859.c357423470@nixpkgs.nixlore.dev>
In-Reply-To: <31859@nixpkgs.nixlore.dev>
References: <31859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31859#issuecomment-357423470
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having taken a quick look I can see that Keepass requires `buildDotNetPackages` which in turn calls `mono`.  `mono` in `all-packages.nix` is set to `mono40`.  I'm going to look at changing this on the Keepass package to use `mono50` instead.
