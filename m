From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Tue, 14 Apr 2020 15:38:32 +0000
Message-ID: <84522.c613516132@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-613516132
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Could you show your nginx/PHP configuration? It looks like it might be trying to use `CLONE_NEWUSER`, in which case you'll have to set `boot.kernel.sysctl."kernel.unprivileged_userns_clone" = true;` per b7638115f6e8b73915809bf46acf08f114bbbbd5.
