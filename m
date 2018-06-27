From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_IPFS:_cannot_change_owner_and_permissions_of_=E2=80=98/ipns?= =?utf-8?q?=E2=80=99?=
Date: Wed, 27 Jun 2018 21:04:45 +0000
Message-ID: <42672.c400828612@nixpkgs.nixlore.dev>
In-Reply-To: <42672@nixpkgs.nixlore.dev>
References: <42672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42672#issuecomment-400828612
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see 2 fixes for this:
  1. Move or otherwise make conditional the `install` lines in `pre-start`
  2. Change the systemd unit dependencies to have `ipfs` stop before `ipfs-init` runs, the start up again after during a rebuild.

I'll have to review the docs on systemd unit deps.
