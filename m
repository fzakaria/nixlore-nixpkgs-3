From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Wed, 26 Nov 2014 15:59:05 +0000
Message-ID: <4997.c64666947@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-64666947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's about good or wrong. Either we decide that stdenv defines `$CC` or not.

I expect only a handful of packages need it, so we might avoid defining it in general, and only solve the particular cases (or have a setup hook for those cases).

BTW, it's slightly strange naming that the stdenv's compiler is `stdenv.gcc` even if it was overridden and refers to a different compiler. We might better call it `stdenv.cc`, just as we have general naming for `stdenv.shell` (even though in that case we actually assume it's bash).
