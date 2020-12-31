From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Thu, 31 Dec 2020 12:57:56 +0000
Message-ID: <74316.c752952886@nixpkgs.nixlore.dev>
In-Reply-To: <74316@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#issuecomment-752952886
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me rephrase:

I think having `systemd.nspawn.<name>.enable` imply `systemd.services.'systemd-nspawn@<name>'.enable` makes sense. We should add that.

the explicit `wantedBy` is needed because NixOS doesn't handle the upstream `[Install]` sections in unit files

So we should also add that.

That you needed
```
 systemd.targets.machines.enable = true;
```
surprises me though.   `enable = true` is the default for all systemd units.
