From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Tue, 27 Sep 2016 00:55:00 +0000
Message-ID: <18962.c249739083@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-249739083
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 That's a separate issue, I believe. Even without the nss module, resolved should handle requests to its DBus API and work independently; i.e. resolution can be performed with `systemd-resolve <IP or domain>`.

In my case, I've forced a symlink from `{systemd}/usr/lib/systemd/resolved.conf` -> `/etc/resolve.conf` to use the resolved stub resolver instead. This issue can be reproduced in any of these configurations, as resolved is still listening on `127.0.0.53` and DBus when its service is enabled.
