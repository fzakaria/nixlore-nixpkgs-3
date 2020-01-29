From: "utsl42" <utsl42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: use systemd tmpfiles instead of preStart
Date: Wed, 29 Jan 2020 18:45:46 +0000
Message-ID: <78419.c579902006@nixpkgs.nixlore.dev>
In-Reply-To: <78419@nixpkgs.nixlore.dev>
References: <78419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78419#issuecomment-579902006
X-GitHub-Login: utsl42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The directory needs to exist, and have the right permissions for the unifi unit to start. So I think `d` is the right one to use. At any rate, after this change, I can reliably uninstall unifi, `rm -rf /var/lib/unifi`, reinstall, and have it come up. Couldn't do that before.
