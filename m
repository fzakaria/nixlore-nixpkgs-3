From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Thu, 29 Sep 2016 22:26:04 +0000
Message-ID: <19054.c250609724@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-250609724
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your change made it work just by accident due to the always-true bug: in reality the computed value of `services.xserver.desktopManager.default` is actually `none` (note the `apply` logic on that option definition which acts on the default `""`), which makes `defaultSessionName = "xterm + none"`, which then makes `(elem defaultSessionName dmcfg.session.names)` false, which leads to `user-session` setting  not being added to the config file at all.

But regardless, I think we should keep the obvious thing (`services.xserver.windowManager.i3.enable = true;`) doing the right thing. Maybe the safest thing would be to totally revert 29caa185a7e4aaa0d621a4f117f3e8f653261fda for 16.09 and then properly fix the wm/dm mess in unstable.
