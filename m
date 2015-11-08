From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgitLocal uses an incorrect way to get the git directory
Date: Sun, 08 Nov 2015 18:57:21 +0000
Message-ID: <10873.c154857541@nixpkgs.nixlore.dev>
In-Reply-To: <10873@nixpkgs.nixlore.dev>
References: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873#issuecomment-154857541
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another temporary fix is to give the nixbld group (the build users) group permission on your repo:
- make nixbld the group on everything
- give nixbld read on everything, and execute on all directories
- give nixbuild write on `.git` and children
- remove sticky bit on `.git` and children

This is obviously an unsatisfactory long term solution. On a multi user system with mutually untrusted users with the power to use nix, this is unsafe as other users could write malicious derivations to mess with your repo.
