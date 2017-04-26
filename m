From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce for the kernel package in grsecurity.enable is a bit awkward
Date: Wed, 26 Apr 2017 15:36:51 +0000
Message-ID: <25246.c297450995@nixpkgs.nixlore.dev>
In-Reply-To: <25246@nixpkgs.nixlore.dev>
References: <25246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25246#issuecomment-297450995
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had initially used asserts to make sure the kernel was sensible, but that turned out to not work at all ... Without being able to use assert, I really would prefer not exposing the option to end-users.

I made the choice of kernel non-optional after receiving multiple reports that eventually turned out to be misconfiguration. If we do add a `kernelPackages` option it needs to make clear not to change from default willy nilly.
