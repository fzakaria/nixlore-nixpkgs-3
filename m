From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix mysql test after #63862
Date: Wed, 03 Jul 2019 02:05:36 +0000
Message-ID: <64199.c507908959@nixpkgs.nixlore.dev>
In-Reply-To: <64199@nixpkgs.nixlore.dev>
References: <64199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64199#issuecomment-507908959
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped All generated `preStart` and `postStart` scripts in our `systemd` modules run with `-e` and this is where I went wrong. The way `writeShellScript` works currently is more general purpose and probably should remain that way I guess... Thanks!
