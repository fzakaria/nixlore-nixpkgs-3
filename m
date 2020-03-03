From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Tue, 03 Mar 2020 19:53:24 +0000
Message-ID: <80812.c594137400@nixpkgs.nixlore.dev>
In-Reply-To: <80812@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#issuecomment-594137400
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The distinction between `buildInputs` and `nativeBuildinputs` is only relevant for cross-compiling. In regular builds (no cross-compilation), both can be used interchangeably and won't affect which drvs are dependencies (`nix-store -q --references`) of the resulting build output.

Actually, it seems that connman just references the openvpn binary (`sbin/openvpn`) in `connman-vpnd`. A dependency only needs to be added to `*buildInputs` when it should modify the build environment in some way, like setting up library paths. This is not needed for `openvpn` and in fact most of the other `buildInputs`, so they can be removed. Here's my patch: https://github.com/erikarvstedt/nixpkgs/commit/cd1273bca9275ea6bb6a5d0ea440521db34d66d2.
