From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: starting multiple x sessions
Date: Sun, 29 Mar 2020 07:25:19 +0000
Message-ID: <83646.c605597383@nixpkgs.nixlore.dev>
In-Reply-To: <83646@nixpkgs.nixlore.dev>
References: <83646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83646#issuecomment-605597383
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not surprisingly, some things exist, it's just that most programs you run don't fail so extremely; `services.xserver.exportConfiguration = true;` (found via https://rycwo.xyz/2019/02/07/nixos-series-configuring-xinit ) ~~somehow prevents startx from self mutilation by cutting all its own limbs off and gouging it's own eyes out - which would be a nice behaviour to avoid in any case.~~

~~Or rather, the "somehow"raises the question of why startx with no configuration is so horrible that it gives the system a converse of locked-in syndrome. - prevents the system from receiving any manner of HID-resembling input.~~

FWIW, if you happen to have SSH, that still works. Just don't try "PermitEmptyPasswords yes" because that will somehow break PAM with an error I don't have on hand anymore.
