From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Renames stateVersion to stateEpoch
Date: Wed, 14 Nov 2018 18:33:34 +0000
Message-ID: <50112.c438769388@nixpkgs.nixlore.dev>
In-Reply-To: <50112@nixpkgs.nixlore.dev>
References: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-438769388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we'd really need is a state version for everything that needs state separately. So nginx has its state version, postgresql, etc. These are 0 by default and increase on every state incompatible update. Advantages:
- Allows users to only update/migrate a single part
- We could implement automatic migrations for some parts and only provide manual ones for others

In addition, these state versions could be stored alongside the data itself, in `/var/lib/nixos/stateversion` preferably. To be able to access these values in the configuration, we should modify `nixos-rebuild` to read the target hosts `stateversion` file and pass it to the configuration at the start. This has the advantage that nobody needs to track this version in their configuration, which I always thought was a bit annoying and unnecessary.

So *if* we're gonna change how this state version thing works, why not go all out and implement it properly.
