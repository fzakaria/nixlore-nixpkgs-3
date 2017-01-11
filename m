From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cjdns can't create keys in /etc
Date: Wed, 11 Jan 2017 19:02:28 +0000
Message-ID: <21038.c271962138@nixpkgs.nixlore.dev>
In-Reply-To: <21038@nixpkgs.nixlore.dev>
References: <21038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21038#issuecomment-271962138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProtectSystem = "full" prevents writing the keys (/etc is read-only).

pre-start should be refactored to a separate systemd service without
that restriction, and cjdns run with that restriction in another
service.
