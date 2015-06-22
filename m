From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Mon, 22 Jun 2015 09:54:39 +0000
Message-ID: <8318.c114054602@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-114054602
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't want NixOS to have separate fonts configuration. The only reason for those patches is to work around fontconfig version incompatibilities (requiring us to have different config files for 2.10 and 2.11, IIRC).

I guess we just need to build Fontconfig with `--sysconfdir=/etc` to ensure `<include ignore_missing="yes">conf.d</include>` is resolved properly on Gentoo.
