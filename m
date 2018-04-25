From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: better names for cc and bintools
Date: Wed, 25 Apr 2018 14:54:38 +0000
Message-ID: <39458.c384316820@nixpkgs.nixlore.dev>
In-Reply-To: <39458@nixpkgs.nixlore.dev>
References: <39458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39458#issuecomment-384316820
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It was quite ugly before. Just one thing:

Multi-target compilers like clang need single-target wrappers, so the wrappers need to atleast add the target if one isn't already there. (Make sure not to make `targetPrefix` itself change but rather just the prefixing optional as that attribute is used downstream.)

Probably also good to change GCC so it also has a targetPrefix attribute for consistency.
