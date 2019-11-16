From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lean can't be built on i686
Date: Sat, 16 Nov 2019 20:58:56 +0000
Message-ID: <73493.c554673822@nixpkgs.nixlore.dev>
In-Reply-To: <73493@nixpkgs.nixlore.dev>
References: <73493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73493#issuecomment-554673822
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also see #36947

This issue is different. The problem here stems from the fact that Lean tries to link against `libgcc.a` in gcc instead of `libgcc_s.so` in gcc-lib. The question is why it is so?
