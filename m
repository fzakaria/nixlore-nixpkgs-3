From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager cannot save settings anymore
Date: Thu, 01 May 2014 09:51:45 +0000
Message-ID: <2448.c41896356@nixpkgs.nixlore.dev>
In-Reply-To: <2448@nixpkgs.nixlore.dev>
References: <2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2448#issuecomment-41896356
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, adding dconf to systemPackages and running "nixos-rebuild test" fixes it. But removing dconf and re-running "nixos-rebuild test" doesn't undo the fix. It seems that dconf stays active until I reboot. :/  Running `systemctl restart dbus.service` afterwards doesn't help either.

What makes dconf "stick around" in the system like that?
