From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp server missing KDE option
Date: Mon, 07 Sep 2020 15:00:46 +0000
Message-ID: <57717.c688378924@nixpkgs.nixlore.dev>
In-Reply-To: <57717@nixpkgs.nixlore.dev>
References: <57717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57717#issuecomment-688378924
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting something like this

`services.xrdp.defaultWindowManager = "${config.services.xserver.displayManager.session.script} pantheon+none";`

rebuild fails with 

`error: value is a list while a set was expected, at /root/nixos/machines/zipper/configuration.nix:46:43`

even on unstable. but that setting should be a string, as it is. the error makes no sense

same with the mentioned examples like 

`services.xrdp.defaultWindowManager = "${config.services.xserver.displayManager.session.script} mate+none";`
