From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Sun, 02 Mar 2014 09:21:58 +0000
Message-ID: <1434.c36449861@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-36449861
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cont.)  This results in the state that bash in glibc gets hardcoded to a bootstrap version of bash.

The easiest way to resolve this 2-cycle seems (to me) to have both final versions in **one** derivation output. I would do that e.g. by building bash separately, and then when building glibc copy bash and change its linking section to use libc from the common $out (linking section is the only reference of bash to glibc).
