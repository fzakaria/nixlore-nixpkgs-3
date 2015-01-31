From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sstp client.
Date: Sat, 31 Jan 2015 12:24:50 +0000
Message-ID: <6064.c72315806@nixpkgs.nixlore.dev>
In-Reply-To: <6064@nixpkgs.nixlore.dev>
References: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064#issuecomment-72315806
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is on commit 99c0af0d73979323616dcdb9c1b1092e4d640058 (same as proposed here), git status shows no local changes.
I've just run:
```
nix-store --delete /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz
P=$(nix-build . -A sstp); nix-store -q --roots "$P" | xargs rm; nix-store --delete "$P"
nix-build . -A sstp
```
It downloaded sstp from http://prdownloads.sourceforge.net/sstp-client/sstp-client/1.0.9/sstp-client-1.0.9.tar.gz (creating the /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz path again), and built sstp.

I've also tried:
    ls -l /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz; sha256sum /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz
```
-r--r--r-- 1 root nixbld 3243308 Jan  1  1970 /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz
d3d8a26485b2cf0b24e148301b94b3ab9cdb17700ecd7c408b8fd6ad16f7fc4e  /nix/store/4shvfgcafmjs3l2gvzy2n68rn82lga51-sstp-client-1.0.9.tar.gz
```
@lethalman can you compare this with your downloaded file? I have no idea why the hash might be different for you :-<
