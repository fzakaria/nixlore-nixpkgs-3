From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Fix environment type -> allows overriding
Date: Tue, 15 May 2018 17:58:34 +0000
Message-ID: <38356.c389257913@nixpkgs.nixlore.dev>
In-Reply-To: <38356@nixpkgs.nixlore.dev>
References: <38356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38356#issuecomment-389257913
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been backported to 18.03 (df4eae6a01b560372746974b9dfd47b600ea391d) but the follow-up fix on master (fb2a8d66699c96d6a687eb71ebfcca08e3405037) has not been backported.

I think this is why my box's config no longer evaluates on 18.03.  Can folks involved take a look and backport that second commit if it's appropriate/okay/safe? cc @Infinisil @oxij (committers).

FWIW the error I'm getting is this, which may not be related (but checking the follow-up commit seems warranted regardless):

```
error: The unique option `systemd.services.hydra-manual-setup.environment.PATH' is defined multiple times, in `/etc/nixos/hydra.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/systemd.nix'.
```

Where nixos channel is: `/nix/store/zrvfh80xckr2acbmfn34xkkaszsjd8yv-nixos-18.03.132336.ef74cafd3e5`.
