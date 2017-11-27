From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: downgrades kodiPlugin.joystick to compatible version 1.3.2
Date: Mon, 27 Nov 2017 17:07:44 +0000
Message-ID: <30790.c347251319@nixpkgs.nixlore.dev>
In-Reply-To: <30790@nixpkgs.nixlore.dev>
References: <30790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30790#issuecomment-347251319
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I look at the continuous-integration tests that did fail it looks like that has nothing to do with my package.

It looks more that whatever tree it tries uses kodi itself seem to fail to compile:

> cannot build derivation â€˜/nix/store/r7syh7mfdm9f65zyrc3jg89zg0rw627z-kodi-plugin-peripheral.joystick-1.3.2.drvâ€™: 1 dependencies couldn't be built

Why does a bug in kodi compilation unrelated to my package stop the merge of my changes?

I commited it over a month ago, @wizeman agrees that it fixes joystick support for kodi. I don't really get why its so complicated to merge than bugfix.

Its pretty streight forward, the 1.3.7 peripheral.joystick package is defect cause incompatible, switching to 1.3.2 fixes that problem, there are no regressions, so merge it! 

If you have buggy tests or kodi is not building correctly fix it, but dont block this merge with things that are unrelated to this bugfix.
