From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sun, 30 Oct 2016 11:40:01 +0000
Message-ID: <15931.c257146084@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-257146084
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see, that should be more correct with macros. I'm not certain whether the advantage is worth the extra `__NIX_FILE__` hassle. There seems to be a slight risk that some code using the macro won't see any `__NIX_FILE__` value at all.

Neither of these approaches solve the `assert` calls we have in `xorg` headers, as I'm very reluctant to touch such common stuff as `assert.h`, but I suppose we can ignore that case (leaving the `#line` hack in those).
