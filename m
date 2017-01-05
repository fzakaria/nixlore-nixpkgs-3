From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth doesn't work
Date: Thu, 05 Jan 2017 13:50:02 +0000
Message-ID: <21604.c270648005@nixpkgs.nixlore.dev>
In-Reply-To: <21604@nixpkgs.nixlore.dev>
References: <21604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21604#issuecomment-270648005
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #20864
to workaround add the user owning dbus process (ps aux |grep dbus-launch | awk '{ print $1 }' |uniq)
to group lp  (in /etc/nixos/configuration.nix; extraGroups = [ .... "lp" ]) then nixos-rebuild boot
