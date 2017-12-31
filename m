From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: allow compilers to specify unsupported hardening modes
Date: Sun, 31 Dec 2017 04:27:48 +0000
Message-ID: <29483.c354584683@nixpkgs.nixlore.dev>
In-Reply-To: <29483@nixpkgs.nixlore.dev>
References: <29483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29483#issuecomment-354584683
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to use this for `gccCrossStageStatic`, which I think cannot do some of this stuff. That would just be adding some `stdenv.lib.optionals crossStageStage [ .. ]` to the GCC derivations. @bnikolic what do you think, since you just hit this in #33167?
