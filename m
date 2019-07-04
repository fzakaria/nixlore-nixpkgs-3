From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-session-ui: 4.9.11 -> 4.9.12
Date: Thu, 04 Jul 2019 11:46:34 +0000
Message-ID: <63781.r257996692@nixpkgs.nixlore.dev>
In-Reply-To: <63781@nixpkgs.nixlore.dev>
References: <63781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63781#pullrequestreview-257996692
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It appears they removed `dde-dman-portal` 
* https://github.com/linuxdeepin/dde-session-ui/commit/3bd028cf135ad22c784c0146e447ef34a69af768

so patching that should be removed and any `buildInputs` added for it.

* `etc/deepin/greeters.d/00-xrandr`

Appears to be a bash script.
Maybe should be wrapped with it's runtime deps in PATH?

* `bin/deepin-greeter`

Is a bash script that executes everything in `/etc/deepin/greeters.d/`.

And weirdly there's `deepin/greeters.d/lightdm-deepin-greeter` there which just executes `bin/lightdm-deepin-greeter`
Don't know what that's about but it doesn't make any sense to me :rofl:
