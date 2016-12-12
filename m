From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure dbus detects new services
Date: Mon, 12 Dec 2016 15:47:31 +0000
Message-ID: <20871.c266465320@nixpkgs.nixlore.dev>
In-Reply-To: <20871@nixpkgs.nixlore.dev>
References: <20871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20871#issuecomment-266465320
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Just to be sure, you applied the patch and rebooted before testing ?
The current dbus config is irremediably broken and will require a reboot anyway.

To test the patch, you need first to apply the patch, disable avahi and reboot. On a machine booted with the patch (and avahi disabled), you can now enable avahi with `nixos-rebuild switch` and it should load correctly.
*replace avahi with any previously failing dbus client.
