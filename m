From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix id mismatches
Date: Sat, 07 Nov 2015 03:20:45 +0000
Message-ID: <6722.c154609424@nixpkgs.nixlore.dev>
In-Reply-To: <6722@nixpkgs.nixlore.dev>
References: <6722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6722#issuecomment-154609424
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading to _15.09_, I get the following error when performing `nixos-rebuild switch`:

```
warning: not applying UID change of user ‘ntp’
```

Thrown from: https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/nixos/modules/config/update-users-groups.pl#L166

From `nixos/modules/misc/ids.nix` I can see its value is `ntp = 179;`.

It was changed by https://github.com/NixOS/nixpkgs/pull/6722/files. Its uid
was formerly `3` and `179` was free.

My current entry in `/etc/passwd` is:

```
ntp:x:3:65534:NTP daemon user:/var/lib/ntp:/run/current-system/sw/bin/nologin
```

and no other entry map to `179`.

Anyone (@joachifm) knows how this can be fixed?. Note that my config has
`mutableUsers = false;`.
