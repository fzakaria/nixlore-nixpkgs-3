From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] nixos/libinput: apply options to all device types
Date: Fri, 06 Dec 2019 20:54:36 +0000
Message-ID: <73785.c562733671@nixpkgs.nixlore.dev>
In-Reply-To: <73785@nixpkgs.nixlore.dev>
References: <73785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73785#issuecomment-562733671
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I have a hypothesis why this is either all or nothing. It is because `NaturalScrolling` option for libinput is always set, so even if you don't set `services.xserver.libinput.naturalScrolling` it will be set to `false`, applying this setting to all devices.
