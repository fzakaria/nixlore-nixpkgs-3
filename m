From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error in texlive-combined-2016
Date: Tue, 25 Apr 2017 14:45:44 +0000
Message-ID: <25061.c297053639@nixpkgs.nixlore.dev>
In-Reply-To: <25061@nixpkgs.nixlore.dev>
References: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061#issuecomment-297053639
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try
```
nix-build -E 'with import <nixpkgs> {}; texlive.combine {inherit (texlive) scheme-medium;}' --keep-failed
```
and peek into the build directory (in /tmp). Not sure how useful that would be though.

Do you have anything in any of the nixpkgs config locations?
