From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/boot: rename network interfaces already in stage 1
Date: Mon, 27 Aug 2018 00:27:23 +0000
Message-ID: <39329.c416084442@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329#issuecomment-416084442
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "predictable" tests fail on aarch64 because the tests expect hardcoded `ens3` and `ens4`, and the predictable names on arm are obviously different. That's not new (was the same without this PR): 
https://hydra.nixos.org/job/nixos/unstable-aarch64/nixos.tests.predictable-interface-names.vm-test-run-predictableInterfaceNames.aarch64-linux/all never succeeded on Hydra.
