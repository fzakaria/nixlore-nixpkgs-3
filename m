From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vagrant: build and install vagrant-libvirt plugin
Date: Mon, 17 Dec 2018 10:28:14 +0000
Message-ID: <52413.rc242094135@nixpkgs.nixlore.dev>
In-Reply-To: <52413.patch.08488bcf946e@nixpkgs.nixlore.dev>
References: <52413@nixpkgs.nixlore.dev> <52413.patch.08488bcf946e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52413#discussion_r242094135
X-GitHub-Login: Mic92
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

Is this some kind of registry of installed plugins or what does this function do?
