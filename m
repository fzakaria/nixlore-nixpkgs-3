From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: 1.12.2 -> 1.14.4
Date: Thu, 20 Dec 2018 16:27:01 +0000
Message-ID: <51122.c449055432@nixpkgs.nixlore.dev>
In-Reply-To: <51122@nixpkgs.nixlore.dev>
References: <51122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51122#issuecomment-449055432
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re:paths, the ethtool/sed are expected to be on PATH instead of in particular locations, so our substituteInPlace commands don't touch them up.  If the PATH assumption is okay that's fine otherwise it's easy enough to fix.  Also there's references to `/usr/bin/dbus-send` command in `ExecReload` but they are present in what we're using today-- perhaps those files aren't used, or we'd be seeing complaints in our logs! :)
