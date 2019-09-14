From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Sat, 14 Sep 2019 13:58:55 +0000
Message-ID: <67232.c531481876@nixpkgs.nixlore.dev>
In-Reply-To: <67232@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#issuecomment-531481876
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `StateDirectory` was caused by me because I had to run `nixos-install` twice. I started the machine during those invocations which did the chown to the subuid/gid range but the `nixos-install` recreated some directories such as `/var/lib` as the host uid 0.

Nevertheless, `nscd` won't start because `machinectl` will default to enable user namespaces which breaks `DynamicUser` support, see the main issue #57083 and the WIP PR #67336.
