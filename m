From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.gitlab doesn't install with grsecurity enabled
Date: Wed, 07 Dec 2016 01:31:11 +0000
Message-ID: <20959.c265328721@nixpkgs.nixlore.dev>
In-Reply-To: <20959@nixpkgs.nixlore.dev>
References: <20959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20959#issuecomment-265328721
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling mprotect hardening for ruby due to a single gem is unacceptable. What you can do is define a dedicated ruby for gitlab, which does `paxmark m $out/bin/ruby` or whatever is needed to get the gem in question working. Setting PaX flags via RBAC policy is another possibility, but requires more setup and is currently poorly supported.
