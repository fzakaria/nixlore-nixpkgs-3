From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 10:47:50 +0000
Message-ID: <51047.c441596477@nixpkgs.nixlore.dev>
In-Reply-To: <51047@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#issuecomment-441596477
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the Darwin issue, you _might_ solve it by adding CoreFoundation as an optional build input when building on Darwin.

it would look like:
```nix
{ stdenv, fetchFromGitHub, buildGoPackage, CoreFoundation }:
  # blahcode
  buildInputs = stdenv.lib.optionals stdenv.hostPlatform.isDarwin [ CoreFoundation ];
```
