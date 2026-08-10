From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opendkim: unix domain sockets
Date: Mon, 10 Aug 2026 13:37:03 +0000
Message-ID: <27260.c5241041899@nixpkgs.nixlore.dev>
In-Reply-To: <27260@nixpkgs.nixlore.dev>
References: <27260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27260#issuecomment-5241041899
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original request for inline OpenDKIM configuration is now covered by `services.opendkim.settings` from #333758.

However, the underlying socket-permission issue still appears relevant: the OpenDKIM service currently uses `UMask = "0077" ` at the systemd level, and users may still need to explicitly configure `services.opendkim.settings.UMask = "0002"` for Postfix to access the Unix socket.
