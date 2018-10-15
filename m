From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Mon, 15 Oct 2018 17:04:26 +0000
Message-ID: <43133.c429934434@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-429934434
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build fails for me.

> signon_enum_types probably needs to added to https://gitlab.com/accounts-sso/libsignon-glib/blob/80e08a8045d2e91f0c460c94d0356d471b0f8178/tests/meson.build#L3

I can't reproduce it but I'll apply your suggestion so you can test.

Edit: Weird can't even on a different machine.

> Also libsignon-glib no longer depends on signond at build time. I think they just use the D-Bus interface.

Right, I'll remove it from the build inputs in that case.

> I am not really sure what elementary wants signond for, now that the library is decoupled.

Thinking the same thing here.

> Also do we need libgsignon-glib when elementary is abandoning it?

Yes. the gsignond plugins need it for now at least.
All is in flux :smile:
