From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: unable to reload configuration: Failed to open "/etc/dbus-1/system.conf"
Date: Mon, 05 Sep 2016 17:09:35 +0000
Message-ID: <16514.c244787777@nixpkgs.nixlore.dev>
In-Reply-To: <16514@nixpkgs.nixlore.dev>
References: <16514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16514#issuecomment-244787777
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could give `dbus` a `passthru.interfaceVersion` attribute, like systemd, to tell `switch-to-generation` when `dbus` should be restarted rather than reloaded.
