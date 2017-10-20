From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: init at 0.1.1
Date: Fri, 20 Oct 2017 15:40:34 +0000
Message-ID: <30598.c338243264@nixpkgs.nixlore.dev>
In-Reply-To: <30598@nixpkgs.nixlore.dev>
References: <30598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30598#issuecomment-338243264
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only happens when evaling the tarball for darwin, so I guess `cc.libc` is not uniform across all the archs. You can try using `getDev stdenv.cc.libc` or `stdenv.cc.libc_dev` (the same thing), they should be more robust than accessing `.dev` directly.
