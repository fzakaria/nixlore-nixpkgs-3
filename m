From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowPrio removed from rustBeta and rustUnstable
Date: Tue, 30 Aug 2016 02:05:58 +0000
Message-ID: <18101.c243312300@nixpkgs.nixlore.dev>
In-Reply-To: <18101@nixpkgs.nixlore.dev>
References: <18101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18101#issuecomment-243312300
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lowPrio` sets the `meta.priority` attribute to a low value. This means if you install both `rust` with `rustBeta` or `rustUnstable` in one environment, the binaries from rust will take precendence and are symlinked. This has nothing to do with hydra.

As the three different rust versions have different derivation names, they shouldn't be updated with `nix-env -u`.

The rust expressions mentioned above only refer to an attribute set containing `rustc` and `cargo`. Hydra won't recurse into attribute sets by default. Only the `rustc` and `cargo` from the stable rust expression are exposed a few lines below of your diff.

Apart from that, the commit does not follow our style guidelines (C4 2.3.3), its description does not indicate the desired effect (that the packages should be built by hydra, C4 2.3.7) and furthermore does not what it's supposed to do (C4 2.3.2). So even if we had C4, your patch would have no chance of being accepted in this state because it's wrong.
