From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sat, 23 Apr 2016 12:04:38 +0000
Message-ID: <14907.c213728042@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-213728042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do not change this filtering, we should at least document it in http://nixos.org/nixpkgs/manual/#fun-substituteAll

To me there seems a more pressing "silent" problem: if you forget to put `$var` into env or make a typo somewhere, any `@var@` occurrences just won't be substituted. We might make `substituteAll` check afterwards that no such references have remained.
