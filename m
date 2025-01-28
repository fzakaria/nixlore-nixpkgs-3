From: "adamnovak" <adamnovak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Error_updating_nix_store_on_NFS:_removing_extended_attribut?= =?utf-8?q?e_=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Tue, 28 Jan 2025 17:07:46 +0000
Message-ID: <29778.c2619588804@nixpkgs.nixlore.dev>
In-Reply-To: <29778@nixpkgs.nixlore.dev>
References: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778#issuecomment-2619588804
X-GitHub-Login: adamnovak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperKenVery I think it's closed because the solution is to use the new `ignored-acls` setting in `nix.conf` from https://github.com/NixOS/nix/pull/4765, and to add the offending attribute names there, and then `nix` will ignore them instead of trying to remove them.
