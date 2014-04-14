From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 14:14:57 +0000
Message-ID: <445.c40369987@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40369987
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought that generation of profile information was deterministic (assuming that we run a deterministic program). In docs I see nothing that would confirm either of the possibilities. http://gcc.gnu.org/onlinedocs/gcc-4.8.2/gcc/Optimize-Options.html#Optimize-Options

I found some data that confirm the speedup is likely singificant.
http://gcc.gnu.org/ml/gcc/2013-03/msg00210.html
Just imagine what difference this makes to Hydra.

Note: while the gcc instances might differ, the results produced by each should certainly be binary equal, so the situation doesn't seem too bad to me.
