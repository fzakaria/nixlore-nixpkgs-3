From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 18 May 2021 13:03:31 +0000
Message-ID: <85073.c843152550@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-843152550
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a service mounting the persistent store already? <del>Is it to the same place or somewhere else?</del> You can simply set `systemd.services.mount-pstore.enable = false` to prevent that failure (which doesn't affect anything else - the only thing 'broken' or 'failing' is that very service).

Alternatively you can disable whatever is mounting the persistent store (if feasible, curious what that is) and leave it to this service.
