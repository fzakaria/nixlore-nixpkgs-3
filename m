From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Nix claims to be manylinux compatible
Date: Sat, 11 Mar 2017 11:38:21 +0000
Message-ID: <18484.c285861390@nixpkgs.nixlore.dev>
In-Reply-To: <18484@nixpkgs.nixlore.dev>
References: <18484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18484#issuecomment-285861390
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many manylinux1 binaries don't actually link to any external libraries.  The declaration in Nix's `_manylinux` prevents even these from being installed.  pip itself takes the stance that as long as libc is compatible it will go ahead and do the installation - and if additional libraries are linked against, it's the user's responsibility to deal with it.  It would be a lot more convenient of Nix to take a stance like this.
