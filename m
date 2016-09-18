From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: enable build on macOS
Date: Sun, 18 Sep 2016 19:24:54 +0000
Message-ID: <18135.c247867916@nixpkgs.nixlore.dev>
In-Reply-To: <18135@nixpkgs.nixlore.dev>
References: <18135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18135#issuecomment-247867916
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the breakage. I've made another PR #18739 that hopefully addresses the ugliness.
I still insist that isClang/isGNU should come from `stdenv.cc.cc` as it is the compiler we are wrapping. `stdenv.cc.isGNU` is not even inherited from `stdenv.cc.cc.isGNU`, it is set by stdenv. `stdenv.cc.isClang` uses `stdenv.cc.cc.isClang or false` for default value, but it is still overridable by stdenv. So I think using values from `stdenv.cc.cc` directly makes more sense.
