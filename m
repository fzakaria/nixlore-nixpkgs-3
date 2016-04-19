From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Tue, 19 Apr 2016 11:47:03 +0000
Message-ID: <11944.c211876675@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-211876675
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I don't think that you actually want to override `xkeyboard_config` - it'll mean no binary cache for a lot of GUI packages. So custom `xkeyboard_config` needs to be supplied only to `xorgserver`, `xkbcomp` and `setxkbmap`. In the end you'll get 2 `xkeyboard_config` versions simultaneously, but in return custom layout and binary cache will be functional simultaneously.

And currently I'm doing it this way - https://gist.github.com/binarin/380eda7b08a1c230abbc186887fc5823
