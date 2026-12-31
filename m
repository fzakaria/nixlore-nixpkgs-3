From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: pass environmentFile to account registration service
Date: Thu, 31 Dec 2026 16:15:46 +0000
Message-ID: <608557.c8259302305@nixpkgs.nixlore.dev>
In-Reply-To: <608557@nixpkgs.nixlore.dev>
References: <608557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608557#issuecomment-8259302305
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, I hit exactly this error in production (Google Trust Services, EAB required) and your fix addresses the root cause for the `environmentFile` part.

One thing worth handling in the same pass: for setups where the EAB credentials live in `environmentFile` (`LEGO_EAB_KID` / `LEGO_EAB_HMAC`) but `--eab` itself is passed via `extraLegoFlags`, passing only `EnvironmentFile` may not be sufficient. `extraLegoFlags` are currently only added to the `lego run` options, not to the `lego accounts register` options in `accountService`, and lego 5.x only engages EAB for `accounts register` when `--eab` is given or `LEGO_EAB=true` is set in the environment (the kid/hmac env vars alone don't seem to enable it).

I verified manually on the affected host:

* `lego accounts register` with the env file sourced but no EAB enablement → `registration: could not complete registration: server requires External Account Binding (EAB)`
* Same command with `LEGO_EAB=true` added → account registered successfully

So the account service may also need EAB enablement propagated, e.g. setting

```nix
Environment = [ "LEGO_EAB=true" ];
```

when the cert requests EAB (detected via extraLegoFlags, or whenever environmentFile is set), and/or forwarding the EAB-related flags (--eab, --eab.kid, --eab.hmac, --kid, --hmac) to the register command - the latter would also cover setups that pass kid/hmac inline via extraLegoFlags instead of through the env file.
