From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Wed, 17 Apr 2019 14:08:23 +0000
Message-ID: <59742.c484105583@nixpkgs.nixlore.dev>
In-Reply-To: <59742@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#issuecomment-484105583
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The saving / restoring GC code doesn't belong, as systemd handles that for us.

The device path seem reasonable in the context of keybindings, but keybindings enshrined in the module also seems off-topic for NixOS's services.

Defining keybindings in the core of NixOS is essentially building a desktop environment in our services. Our services should be lighter and more generic. These settings should be in documentation, examples, or NUR.
