From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unpropagate gobjectIntrospection dependency from atk
Date: Mon, 04 Dec 2017 03:52:41 +0000
Message-ID: <32296.c348854407@nixpkgs.nixlore.dev>
In-Reply-To: <32296@nixpkgs.nixlore.dev>
References: <32296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32296#issuecomment-348854407
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, the issue is that _its_ files from `apstream-glib` are not added to `XDG_DATA_DIRS`. `gobjectIntrospection` setup hook does that. Should we add a similar setup hook to `appstream-glib`? What about other derivations providing `its` files?
