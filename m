From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus service: use /etc/dbus-1 for configuration
Date: Wed, 01 Feb 2017 12:44:33 +0000
Message-ID: <22343.c276648589@nixpkgs.nixlore.dev>
In-Reply-To: <22343@nixpkgs.nixlore.dev>
References: <22343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22343#issuecomment-276648589
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that D-Bus actually reads its own config file from `/run/current-system/share/dbus-1/{system,session}.conf` first, and then goes to include files from `/etc/dbus-1`. Because of this we can skip copying this configuration to `/etc/dbus-1` and instead just copy `{system,session}-local.conf`.

cc @layus
