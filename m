From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GVim built against GTK 3 can't find icons
Date: Mon, 06 Aug 2018 23:55:13 +0000
Message-ID: <44580.c410888855@nixpkgs.nixlore.dev>
In-Reply-To: <44580@nixpkgs.nixlore.dev>
References: <44580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44580#issuecomment-410888855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any icon theme installed? `gtk2` had stock icons built-in, whereas `gtk3` requires an icon theme. Also, `wrapGAppsHook` should be added to `gtk3` variant’s dependencies, since it is required for things like file chooser dialogues.
