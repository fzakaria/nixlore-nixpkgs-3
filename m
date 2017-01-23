From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overwrites existing files in /etc
Date: Mon, 23 Jan 2017 17:02:54 +0000
Message-ID: <22005.c274548619@nixpkgs.nixlore.dev>
In-Reply-To: <22005@nixpkgs.nixlore.dev>
References: <22005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22005#issuecomment-274548619
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs, quite notably I just have finished fighting a counterexample to your statement -- https://github.com/NixOS/nixpkgs/issues/22062!

In my case, a stale regular file `/etc/cups/cupsd.conf` was _silently_ preventing a proper symlink from being installed during `rebuild-switch`.
