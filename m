From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 23 Feb 2019 06:33:22 +0000
Message-ID: <56227.c466622258@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466622258
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still catching up on things but this looks great!

Tiny minor nit: `if v ? extra then v.extra else XYZ` is simpler as `v.extra or XYZ`.  Possibly slightly friendlier to eval but mostly I think it's a lot easier to read (although it's used sparingly enough it's easy to miss that `or` is an operator and isn't logical or bitwise but something else :)).
