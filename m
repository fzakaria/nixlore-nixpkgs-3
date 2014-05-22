From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix mkpasswd: use the git repository
Date: Thu, 22 May 2014 08:30:27 +0000
Message-ID: <2673.c43861227@nixpkgs.nixlore.dev>
In-Reply-To: <2673@nixpkgs.nixlore.dev>
References: <2673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2673#issuecomment-43861227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function `fetchFromGitHub` is not in release yet. The same holds for other functions related to unstable downloads (`fetchpatch`, `fetchzip`). This state really complicates porting similar simple fixes to release.

Therefore, I suggest we port all those functions, including the state of `fetchurl` as in current master. I can do it myself. That shouldn't even change any hashes by itself (!), so I think it's safe. Do you agree, @edolstra and others?
