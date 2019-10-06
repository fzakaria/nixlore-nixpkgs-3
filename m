From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build libinput to look for local quirks in /etc
Date: Sun, 06 Oct 2019 15:35:23 +0000
Message-ID: <70520.c538758540@nixpkgs.nixlore.dev>
In-Reply-To: <70520@nixpkgs.nixlore.dev>
References: <70520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70520#issuecomment-538758540
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the right thing to do. `/etc` directory is declarative if you are using NixOS. Putting configuration in libinput's closure leads to needless rebuilds as well. I actually thought we set this globally for Meson! While autoconf defaults sysconfdir to `/etc`, Meson defaults to `$prefix/etc`. We should try to make this more consistent.
