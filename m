From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd,dtools,dub: 2.079.0 -> 2.079.1 and wrap ldc2 binary with $CC
Date: Fri, 11 May 2018 16:26:46 +0000
Message-ID: <40228.c388414596@nixpkgs.nixlore.dev>
In-Reply-To: <40228@nixpkgs.nixlore.dev>
References: <40228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40228#issuecomment-388414596
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error
`warning: path '/nix/store/540f42qs5p6xsrvbhkr1j0v60clh066b-phobosUnittests-2.067.1' claims to be content-addressed but isn't
error: unexpected end-of-file`
was first mentioned in https://github.com/NixOS/nixpkgs/issues/39951. -> cc @voobscout 

Removing the phobosUnittests resolves this.
Because I disabled all tests while bisecting the first error I didn't see this second error.
I don't want to just remove the tests, so I will try to bisect this problem too.
