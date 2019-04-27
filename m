From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/window-managers/i3: write config file to `/etc/i3/config`
Date: Sat, 27 Apr 2019 19:57:49 +0000
Message-ID: <60223.c487315205@nixpkgs.nixlore.dev>
In-Reply-To: <60223@nixpkgs.nixlore.dev>
References: <60223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60223#issuecomment-487315205
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so that the config can be overriden. This PR might break some configs, thus the addition may be needed ?

You mean that `/etc/i3/config` is overrideable? I don't think that this is needed. In contrast to the `sway` module which seems to have used a config, `i3` never used `/etc/i3/config` before, you could only set configs by using the `configFile` option, for anything else you'd have to override the script in the X startup script.

Or am I missing something?
