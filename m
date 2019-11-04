From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: thunderbird + enigmail not able to interact with gpg agent due to non-gui pinentry
Date: Mon, 04 Nov 2019 18:47:36 +0000
Message-ID: <72765.c549493341@nixpkgs.nixlore.dev>
In-Reply-To: <72765@nixpkgs.nixlore.dev>
References: <72765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72765#issuecomment-549493341
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be handled by the `xserverCfg.enable` condition.

I think you are not seeing the difference. The logic is checking for `xfce` but in upgraded configs, the value is `xfce4-14`.

So on my system that logic would select "gnome3" which is incorrect. I had to override it to select "gtk2" to make it work, because the logic is looking for `xfce` rather than `xfce4-14`.
