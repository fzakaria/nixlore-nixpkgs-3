From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl suspend doesn't work as user
Date: Mon, 13 Feb 2023 11:01:35 +0000
Message-ID: <68462.c1427741963@nixpkgs.nixlore.dev>
In-Reply-To: <68462@nixpkgs.nixlore.dev>
References: <68462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68462#issuecomment-1427741963
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd wants to allow power actions for regular users only if they're on a local logind seat with no other seats active. unfortunately the only citation we can find right now is on [the arch wiki](https://wiki.archlinux.org/title/Allow_users_to_shutdown), but getting this to work on multiseat or remote setup definitely involves polkit.
