From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Sun, 06 Aug 2017 16:13:00 +0000
Message-ID: <27934.c320516317@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-320516317
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin 
`darwin.xcode` is afaik a bridge to provide a `libsystem` for packages like `gccCrossStageStatic`, which are built by apple. I suppose because nobody except apple can built the libsystem from source.

@puffnfresh 
Thx for the link to your `HyperKit` work. I'll take a look on it. However, can you elaborate why cross-building linux binaries on darwin with the `nixpkgs.stdenv.cross` means is (not) enough for producing linux binaries for docker images?
