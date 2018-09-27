From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rspamd: sockets for socketActivation are not always correctly ordered
Date: Thu, 27 Sep 2018 20:59:31 +0000
Message-ID: <47421.c425241264@nixpkgs.nixlore.dev>
In-Reply-To: <47421@nixpkgs.nixlore.dev>
References: <47421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47421#issuecomment-425241264
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the systemd socket documentation and digging around in the systemd source code I have come to the conclusion that right now socket activation can't be made to reliably work with rspamd.

The problem is that while systemd supports having multiple socket units be attached to one service, like I did with the rspamd module, the sockets from the units are delivered to the service with no guaranteed order.

It can be made to work with changes to rspamd since the sockets have names that could be used by rspamd to match the correct socket with the correct controller.
