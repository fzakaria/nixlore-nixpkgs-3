From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-sync-daemon: fix psd-overlay-helper paths
Date: Wed, 19 Feb 2020 18:23:45 +0000
Message-ID: <76998.c588370020@nixpkgs.nixlore.dev>
In-Reply-To: <76998@nixpkgs.nixlore.dev>
References: <76998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76998#issuecomment-588370020
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu Yes of course. Essentially one cannot use [overlayfs mode](https://wiki.archlinux.org/index.php/Profile-sync-daemon#What_is_overlayfs_mode?) Without this change because the helper binary will just fail without available `sudo` and `stat` commands.
