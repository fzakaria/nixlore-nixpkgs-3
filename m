From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package Citrix Receiver 13.1
Date: Sun, 08 Nov 2015 21:43:36 +0000
Message-ID: <8458.c154876517@nixpkgs.nixlore.dev>
In-Reply-To: <8458@nixpkgs.nixlore.dev>
References: <8458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8458#issuecomment-154876517
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I asked on IRC, and what @the-kenny means is to force 32 bit, rather than using force32bit as a parameter, install via `pkgsi686Linux.citrix-receiver`.

That way you don't need to determine `use64bitVersion = stdenv.is64bit && !force32bit;`, just use `stdenv.is64bit` instead of `use64bitVersion`.
