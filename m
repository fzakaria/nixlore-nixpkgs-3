From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 23 Jul 2017 11:51:32 +0000
Message-ID: <27427.c317247701@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317247701
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh. I bisected for hours to find those new `printLines` everywhere.

I think 3cb745d5a69018829ac15f7d5a508135f6bda123 and anything else that
introduced new `printLines` on master needs to be reverted ASAP.

Current master is completely broken. Both `environment.systemPackages`
and `nix-env -i` are unusable ATM.

After those changes are reverted this patch should be applied to master,
then nix's buildenv should be fixed (I see such PR in progress), then we
should wait a while for users to update their nix, and only then reapply
file format changes.
