From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Thu, 18 Jun 2020 00:56:19 +0000
Message-ID: <85820.c645704641@nixpkgs.nixlore.dev>
In-Reply-To: <85820@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#issuecomment-645704641
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it still couldn't bind, as the socket is already in use by the real nginx process

This isn't true if you've enabled `SO_REUSEPORT`, which is sort of recommended for efficiency, etc. Although it being able to bind probably only makes things worse.

Thanks for looking into this, though!
