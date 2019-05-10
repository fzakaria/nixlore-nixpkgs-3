From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Fri, 10 May 2019 16:00:29 +0000
Message-ID: <61202.c491340670@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491340670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think LC_ALL is a good thing to be setting. It overrides the other locale values. LANG is a little bit better. Either way this works correctly in Musl without any modifications. To me it makes sense to patch Glibc until they come to their senses. Builtin C.UTF-8 should be the way forward for localizations, which is the same way C works.
