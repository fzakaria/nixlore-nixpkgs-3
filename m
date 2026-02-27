From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime.denshi: init at 3.10.5
Date: Fri, 27 Feb 2026 07:23:11 +0000
Message-ID: <494341.c3971278615@nixpkgs.nixlore.dev>
In-Reply-To: <494341@nixpkgs.nixlore.dev>
References: <494341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494341#issuecomment-3971278615
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260227072311.2f6wV3V3-wfNMYujlQI0m-THtnlKQsy2xphTcTdNU1s@z>

Update: It seems I didn't test throughly, HVEC videos don't work with generic electron, we really do need the custom electron.
Custom electron source: https://seanime.app/assets/electron/v39.2.7

I do have a working setup with the custom electron but it's pretty much a copy/paste of [pkgs/development/tools/electron/binary/generic.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/electron/binary/generic.nix).
I will push this setup but I don't know whether doing this is better than just packaging the appimage at this point.

If we do go the appimage route, I'll close this pr and open a new one for `seanime-denshi` since it'll use the statically built server binaries from the appimage.
