From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Sat, 28 Jan 2017 08:32:27 +0000
Message-ID: <20871.c275835428@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-275835428
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan 
/run/current system seemed the right place. Services started with a known config location need not use /etc. /etc should be used for config files managed by NixOS but not passed to the services directly. For example, /etc contains zshrc, zprofile, bashrc, groups, passwd and co, because NixOS manages them, but there is no way to pass a specific path to the applications using them. (You do not want to pass a nix-store path to every `bash -l` command.)
On the contrary, most systemd services are started with a specific store path as explicit configuration. (just look at the --config option in `systemctl cat sshd`).
In this case, we used to pass a store path to dbus, but it is not good enough as we need to pass a mutable path. /run/current-system is the perfect place for this as dbus services need always be in sync with the current-system.
Besides, dbus will still load dbus "modules" present in /etc. It seems better to me if these are user managed, without having NixOS putting some symlinks to uneditable readonly directories in there.
