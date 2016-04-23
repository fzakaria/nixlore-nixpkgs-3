From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sat, 23 Apr 2016 06:39:21 +0000
Message-ID: <14907.c213675502@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-213675502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm convinced the filtering is meant to reduce the risk of accidental substitution. It's a convention that standard _global_ env vars are all-uppercase, and typically you have large amount of those in the env. On the other hand, the main intended purpose of `substituteAll` seems to act on converted nix variables which rarely start with an uppercase character.
