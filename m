From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.xfce: use 'XFCE' as the session name
Date: Sat, 28 Mar 2020 13:09:16 +0000
Message-ID: <83589.c605445419@nixpkgs.nixlore.dev>
In-Reply-To: <83589@nixpkgs.nixlore.dev>
References: <83589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83589#issuecomment-605445419
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it have an impact on the correct values of `services.xserver.displayManager.defaultSession` ?

Yes, it does. I have tested it.

The original issue could be fixed in three ways:

1. change the session name, as per this PR (and add a release note to document the change)
2. add a new attribute `services.xserver.desktopManager.session.desktopNames` and use it when generating xsession desktop files
3. override `XDG_CURRENT_DESKTOP` in `services.xserver.desktopManager.session.start` with an `export` command

Maybe the best option is 2.
