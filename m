From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix TigerVNC
Date: Tue, 17 Mar 2015 17:57:34 +0000
Message-ID: <6852.c82498559@nixpkgs.nixlore.dev>
In-Reply-To: <6852@nixpkgs.nixlore.dev>
References: <6852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6852#issuecomment-82498559
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible to parse full version from the name by `(builtins.parseDrvName xorg.xorgserver.name).version` and then extract the major version from that (perhaps during build-time). The server major version doesn't change too often, but I wouldn't guess it should break tigervnc - it still built fine http://hydra.nixos.org/build/20097707#tabs-summary.

/cc maintainer @viric.
