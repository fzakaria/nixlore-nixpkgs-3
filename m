From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hamster-time-tracker doesn't start on current 15.09
Date: Thu, 10 Sep 2015 20:54:14 +0000
Message-ID: <9780.c139375950@nixpkgs.nixlore.dev>
In-Reply-To: <9780@nixpkgs.nixlore.dev>
References: <9780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9780#issuecomment-139375950
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it requires dbus to know about the org.gnome.GConf service. I'm running NixOS 15.09 with GNOME 3 desktop, and it seems to be already enabled (so hamster works). Grepping through nixpkgs source tree, I expected to find something like `services.dbus.packages = [ gconf ]`, but I couldn't find it.

If you don't want to change your desktop configuration, could you try adding `services.dbus.packages = [ pkgs.gnome3.gconf ];` in /etc/nixos/configuration.nix?
