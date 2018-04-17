From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus no longer works in firefox or chromium with gnome 3.28
Date: Tue, 17 Apr 2018 06:21:24 +0000
Message-ID: <37853.c381860357@nixpkgs.nixlore.dev>
In-Reply-To: <37853@nixpkgs.nixlore.dev>
References: <37853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37853#issuecomment-381860357
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ciil thank you, adding `(with pkgs.ibus-engines; [ mozc uniemoji ])` to my user env makes it work.

So it looks like this can happen if:

1. `i18n.inputMethod.enabled = ibus`
2. Firefox/Chromium is installed in the user env

The workaround is to add the same packages in `i18n.inputMethod.ibus.engines` to the user env.
