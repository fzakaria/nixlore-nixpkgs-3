From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nox: fix darwin build
Date: Thu, 04 May 2017 09:26:59 +0000
Message-ID: <25414.c299136789@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414#issuecomment-299136789
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 It is a technical issue related to nixpkgs, not to python itself. If your  package propagates pytest v5 (⚠️ fictional version numbers here) and my package requires v4 _and_ your package, then two different versions of pytest end up in the closure of my package, which is ill defined because only the first one in the python path will be used by python. One solution could be to define a temporary package set where pytest is aliased to v4, the other is to avoid propagating such packages that have different versions in pythonPackages, and let the maintainer pick.
