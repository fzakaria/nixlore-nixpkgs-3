From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: Propagate build inputs, add $LDFLAGS
Date: Mon, 07 Oct 2019 02:29:33 +0000
Message-ID: <70466.c538818658@nixpkgs.nixlore.dev>
In-Reply-To: <70466@nixpkgs.nixlore.dev>
References: <70466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70466#issuecomment-538818658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I had a fundamental misunderstanding when testing apparently.
Before, I tried `propagatedBuildInputs` and it didn't work, however I was calling `/nix/store/qm8p5085lqq2flivwqmmmhjbd7sxlpn6-vlang-0.1.21/bin/v`, and that was dumb, since it wasn't using the shell of the derivation, but my current system.
I used `propagatedBuildInputs` with `nix-shell -p /nix/store/qm8p5085lqq2flivwqmmmhjbd7sxlpn6-vlang-0.1.21` and it works fine now.
Will update with this much simpler method.
