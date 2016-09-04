From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Sun, 04 Sep 2016 18:07:00 +0000
Message-ID: <16514.c244619450@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244619450
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that won't do since dbus configuration changed:
```
Configuration file needs one or more <listen> elements giving addresses
```
I see following options:
- check if we can generate the configuration that works with old dbus versions as well
- change dbus to restart on package change
- ignore reloading errors
