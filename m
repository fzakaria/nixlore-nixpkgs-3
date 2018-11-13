From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser is broken
Date: Tue, 13 Nov 2018 11:06:03 +0000
Message-ID: <50273.c438226896@nixpkgs.nixlore.dev>
In-Reply-To: <50273@nixpkgs.nixlore.dev>
References: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273#issuecomment-438226896
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error seems to be coming from
https://github.com/NixOS/systemd/blob/nixos-v239/src/core/dbus-manager.c#L1700-L1704

which leads us to:
https://github.com/NixOS/systemd/blob/nixos-v239/src/core/dynamic-user.c#L770
