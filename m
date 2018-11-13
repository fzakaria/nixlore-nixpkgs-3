From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Tue, 13 Nov 2018 11:01:45 +0000
Message-ID: <50301.c438225646@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438225646
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth This, theoretically, should have been solved in the refactoring at https://github.com/NixOS/nixpkgs/pull/50233. It looks like it didn't actually.

The issue is that it is kind of required for usage in `meta.tests` (see [this comment](https://github.com/NixOS/nixpkgs/pull/44439/#issuecomment-410434777)).

I must say I am not sure what `config.nixpkgs.config` exactly does, but there is at least a place where the `nginx` module still has an import to `nixpkgs` that I missed in the above refactoring. I'll try to have a look at how and why it's there!
