From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 15:47:50 +0000
Message-ID: <15095.c216273439@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216273439
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314  I don't follow you. 

`makeObject` stores a value in the `override` attribute in the resulting attrset that is very similar to `__unfix__`.  The main difference is that `makeObject`'s `override` attribute is available at class definition time via `self.override`, but this seems more confusing than helpful.  The other difference is that `__unfix__` is slightly more powerful as `override` is definable from `__unfix__` but I don't think think `__unfix__` is definable from `override`.
