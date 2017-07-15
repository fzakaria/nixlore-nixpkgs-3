From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: fetchurl failures
Date: Sat, 15 Jul 2017 16:49:43 +0000
Message-ID: <27406.c315546675@nixpkgs.nixlore.dev>
In-Reply-To: <27406@nixpkgs.nixlore.dev>
References: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406#issuecomment-315546675
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/1ebb05993248af41a0fa2b6c95f02410e6f86a6a is only a breaking change because `configureFlags` now defaults to `[]` instead of being unset when not cross compiling. That would correspond to an empty environment variable being defined.

I assume that would not adversely impact anything, but I could be wrong?
