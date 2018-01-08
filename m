From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Mon, 08 Jan 2018 07:24:50 +0000
Message-ID: <33057.c355897296@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-355897296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In my eyes the performance could be rather significant

> Why?

I didn't mean to imply that there is a large difference in performance.  I meant that performance of some kinds of evaluations is relatively _important_ to me.

`.meta.name`: OK, I suppose.  I expect `.name` will remain a low-level aspect of `derivation`, and some time I'd like to gradually migrate expressions to setting only version-less `.pname` (or called differently) and separate `.version` &ndash; stdenv would generate `.name` in some way for `derivation`.
