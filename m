From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq_server: Don't use getconf optimization on non-Linux systems
Date: Fri, 18 May 2018 23:06:24 +0000
Message-ID: <40738.c390354610@nixpkgs.nixlore.dev>
In-Reply-To: <40738@nixpkgs.nixlore.dev>
References: <40738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40738#issuecomment-390354610
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks feasible; however I think the more sensible change is renaming `stdenv.lib.getBin stdenv.cc.libc` to `stdenv.lib.getBin getconf` (which is defined in `all-packages`) and changing `getconf`s implementation so it references the correct `getconf` path on Darwin.
