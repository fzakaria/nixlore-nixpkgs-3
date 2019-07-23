From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: autodetect nix toolchain instead of Xcode on Darwin
Date: Tue, 23 Jul 2019 23:15:05 +0000
Message-ID: <65308.c514417264@nixpkgs.nixlore.dev>
In-Reply-To: <65308@nixpkgs.nixlore.dev>
References: <65308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65308#issuecomment-514417264
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, now I remember why this was necessary on darwin but not on Linux: the darwin derivations don't have the right hooks to set the environment variables (see https://github.com/NixOS/nixpkgs/pull/41914 for example), so the derivations that use them need to set the right flags.
