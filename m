From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Sun, 12 Apr 2020 12:11:56 +0000
Message-ID: <85065.c612605001@nixpkgs.nixlore.dev>
In-Reply-To: <85065@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#issuecomment-612605001
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about changing session options yet #81652 (comment)?

Right, I guess it depends somewhat on the semantics of `defaultSession`. We currently have this:
>           Graphical session to pre-select in the session chooser (only effective for GDM and LightDM).
>
>           On GDM, LightDM and SDDM, it will also be used as a session for auto-login.

I think having the session bundled with the `autoLogin` makes the most sense UI wise. So one option would be to just add a `autoLogin.session` and make it take priority here:
https://github.com/hedning/nixpkgs/blob/40197cd67c41a8ec6714004dd45db11521d2cb18/nixos/modules/services/x11/display-managers/default.nix#L258-L264

We could then make `defaultSession` either just do «Graphical session to pre-select in the session chooser (only effective for GDM and LightDM)», or leave it alone. Neither option is super, since the pre-selection thing only works in GDM and LightDM, and the auto-login stuff would be sorta superfluous.
