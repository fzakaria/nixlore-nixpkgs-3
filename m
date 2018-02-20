From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: fix cross compilation after switch to gcc 7
Date: Tue, 20 Feb 2018 16:20:59 +0000
Message-ID: <35091.c367031662@nixpkgs.nixlore.dev>
In-Reply-To: <35091@nixpkgs.nixlore.dev>
References: <35091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35091#issuecomment-367031662
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I'm back. Uh oh, I think I need to write more docs if nobody knows the answer :D. This is exactly correct, `buildPackages` does correspond to `nativeBuildInputs`, everything is good.

Only issue is buildPackages.stdenv.cc might also be in use, but whatever. We don't care if temporary tools are made with that.
