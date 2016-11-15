From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use KDE 5 for the graphical installation DVD
Date: Tue, 15 Nov 2016 20:44:54 +0000
Message-ID: <20433.c260762173@nixpkgs.nixlore.dev>
In-Reply-To: <20433@nixpkgs.nixlore.dev>
References: <20433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20433#issuecomment-260762173
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, one reason for the size increase is the use of symlinks in the `kde-env` packages. For example, `/nix/store/3bk7hcg6rrsjffniqfckj8c5krxsji7d-kde-env-gwenview-16.08.2` takes 68 MiB. That's because it consists of ~21K symlinks, each of which requires 4 KiB on my ext4 filesystem. In total the upgrade added ~108K symlinks == 432 MiB to the system closure.
