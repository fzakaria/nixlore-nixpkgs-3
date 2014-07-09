From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd journal is no longer readable by users in "systemd-journal" group
Date: Wed, 09 Jul 2014 02:05:36 +0000
Message-ID: <2865.c48421903@nixpkgs.nixlore.dev>
In-Reply-To: <2865@nixpkgs.nixlore.dev>
References: <2865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2865#issuecomment-48421903
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ACL issues for `/var/log/journal` are a red herring (or, rather, a separate issue due solely to ZFS configuration). The files themselves inside of `/var/log/journal/*` should be group-readable and have that group, without normal unix filesystem permissions.
