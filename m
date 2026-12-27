From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable storage units when available
Date: Sun, 27 Dec 2026 01:11:40 +0000
Message-ID: <607700.r6518382650@nixpkgs.nixlore.dev>
In-Reply-To: <607700@nixpkgs.nixlore.dev>
References: <607700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607700#pullrequestreview-6518382650
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it would be a good idea for us to start making sure to add tests for new systemd features like this? I'm not actually sure this will work as-is, because `storagectl.c` hard codes `/bin/mount` and I don't think we do anything to fix that, and it'd be nice to have a test to try it.
