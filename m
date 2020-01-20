From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More sensible /run/keys behavior in NixOS
Date: Mon, 20 Jan 2020 22:55:55 +0000
Message-ID: <42344.c576453980@nixpkgs.nixlore.dev>
In-Reply-To: <42344@nixpkgs.nixlore.dev>
References: <42344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42344#issuecomment-576453980
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `specialFileSystems` are the things that are mounted in the `initrd`. i.e. they're used to generate the `earlyMountScript` in `stage-1-init.sh`

`/proc,/dev/*,/sys`  and for some arbitrary reason also `/run/keys` which seems the odd one out ;) Perhaps there is some usecase of loading secrets in initrd?


Systemd's initrd has a similar procedure called `mount_setup_early(void);`
