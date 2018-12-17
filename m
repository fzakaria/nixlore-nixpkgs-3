From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vagrant: build and install vagrant-libvirt plugin
Date: Mon, 17 Dec 2018 10:37:14 +0000
Message-ID: <52413.rc242097141@nixpkgs.nixlore.dev>
In-Reply-To: <52413.rc242094135@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev> <52413.rc242094135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413#discussion_r242097141
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/0004-Support-system-installed-plugins.patch b/pkgs/development/tools/vagrant/0004-Support-system-installed-plugins.patch
> @@ -0,0 +1,96 @@
> [...]
> ++      rescue Errno::EACCES
> ++        # Ignore permission denied against system-installed plugins; regular
> ++        # users are not supposed to write there.
> ++        raise unless @system
> ++      rescue Errno::EROFS
> ++        # Ignore read-only filesystem against system-installed plugins; regular
> ++        # users are not supposed to write there.
> ++        raise unless @system

I'm not sure.
