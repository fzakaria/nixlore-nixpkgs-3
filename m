From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xfce
Date: Mon, 01 Apr 2013 09:23:28 +0000
Message-ID: <328.c15709696@nixpkgs.nixlore.dev>
In-Reply-To: <328@nixpkgs.nixlore.dev>
References: <328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328#issuecomment-15709696
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> thunar doesn't automount usb devices, looks like volume management is broken

I did some investigation and now think that it is because our udisks is too old. The chain is follows: thunar uses gio to automount things, gio uses gvfs, gvfs should use udisks but now it does not. To enable this option we should port udisks2 >=1.97.
