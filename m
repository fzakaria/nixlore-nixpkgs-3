From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: fix functionality for non-GNOME environments
Date: Sat, 12 Jan 2019 23:02:57 +0000
Message-ID: <53857.c453787682@nixpkgs.nixlore.dev>
In-Reply-To: <53857@nixpkgs.nixlore.dev>
References: <53857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53857#issuecomment-453787682
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DConf GSettings module requires a DConf service. In my experience, this is achieved by adding `dconf` to `services.dbus.packages` (which has been recently done in https://github.com/NixOS/nixpkgs/pull/46058), `environment.systemPackages` should not be necessary,.
