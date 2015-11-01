From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grass: 6.4.0RC6 -> 7.0.1
Date: Sun, 01 Nov 2015 17:29:07 +0000
Message-ID: <9931.c152847290@nixpkgs.nixlore.dev>
In-Reply-To: <9931@nixpkgs.nixlore.dev>
References: <9931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9931#issuecomment-152847290
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work if these dependencies are installed by other means (e.g., separate invocations of `nix-env -i`)?

Yes, that fixes the issue. I also propose adding a [runtime wrapper](https://nixos.org/wiki/Nix_Runtime_Environment_Wrapper) to `grass`, so that these runtime dependencies get installed and linked to the executable automatically (possibly like vbgl/nixpkgs#1).

---

> But it does not seem to be enough: nothing related to GRASS shows up in the plug-in menu.

On my machine using your new qgis expression, the grass algorithms show up, but still complain about missing dependencies. You bring up the toolbox by clicking on the menu item `Processing -> Tollbox` and then you have to switch to advanced interface at the bottom of this toolbox. They should show up as `Grass GIS 7 command`s.

---

> I’ve updated this PR to enable GRASS support into QGIS

Hmm, could the grass build dependency be made optional and disabled by default? I don't think it should be mandatory to always install grass alongside qgis.

---

As a side note, there is a special directory `applications/gis` for gis applications. Would it make sense to move the grass expression there?
