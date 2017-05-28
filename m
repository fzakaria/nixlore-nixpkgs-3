From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Janestreet 0.9
Date: Sun, 28 May 2017 21:03:26 +0000
Message-ID: <25658.c304540195@nixpkgs.nixlore.dev>
In-Reply-To: <25658@nixpkgs.nixlore.dev>
References: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658#issuecomment-304540195
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your fix for darwin does not change anything.

The issue with `re2` might be an upstream bug: they explicitly require `g++` when they should use the environment variable `CXX` (https://github.com/janestreet/re2/blob/master/src/re2_c/jbuild#L25).

About your last remark about `patdiff`: does this package provides a library or only some binaries? If it’s not a library, it may not belong to `ocamlPackages`.
