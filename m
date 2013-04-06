From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sat, 06 Apr 2013 12:11:38 +0000
Message-ID: <445.c15995159@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-15995159
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gcj job doesn't work on stdenv-updates either. I believe all pre gcc-4.7 versions are broken, due to ppl update (I think). I tried to just copy the expression to use gcj-4.7 by default which built well, but then I encountered a problem in openjdk, where -lgcj couldn't find the library (I don't have a clue why).

I think we should:
- switch other languages to 4.7 or 4.8 by default, and
- resurrect older library versions as I suppose some people will still be interested in some pre-4.7 gcc versions.
