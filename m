From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ec2: Port tests that depend on common/ec2.nix
Date: Sun, 23 Aug 2020 08:33:51 +0000
Message-ID: <79696.c678746223@nixpkgs.nixlore.dev>
In-Reply-To: <79696@nixpkgs.nixlore.dev>
References: <79696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79696#issuecomment-678746223
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the merge conflicts resolved themselves (or GitHub doesn't show a `git push` that happened).

Anyhow - `ec2-nixops` succeeds, but `ec2-config` still fails, because `amazon-init` wants to download things from the internet (which doesn't seem to be in the closure of the building VM), and the VM test runs without network access.

I assume more things need to be added to the initial closure to make it succeed, but the "porting parts" of this test seem to be fine.

I'll mark `ec2-config` as broken, merge this in and will open a followup issue to fix `ec2-config`.
