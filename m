From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Tue, 06 Oct 2026 04:08:30 +0000
Message-ID: <560645.c6009138236@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#issuecomment-6009138236
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006040830.ITzwsLRWqxh4gG190t3KVEtHjAD1WtvE80rHxCNq40g@z>

> Should I also point to the master branch instead of staging?

Apologies, my mistake.
I didn't notice the PR was targeting *staging*.
I just checked and *staging* does have the 20.2.4 bump and the fixes for the new gcc version, so either ~~is fine~~ *works for testing*.
~~If you want to merge to *staging*, then rebasing on *staging* would be appropriate, if you want to merge to *master* then rebasing on *master*.~~
*Edit*: However given the number of rebuilds it should go to *staging* anyway.

I would recommend merging to *staging* either way, since *staging* already has 00588fd9037c0f7550f9346ce697010c3cd98b77, which makes your be59410c9e9c6a6996d07fcad02ee9ed3cd0121d obsolete (i.e. the *python3Packages.inline-snapshot* tests that failed for your *riscv* build have been disabled for the package entirely).
That would otherwise lead to a needless merge conflict elsewhere.
