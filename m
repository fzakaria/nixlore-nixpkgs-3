From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce4-terminal: 0.6.3 -> 0.8.6
Date: Fri, 29 Dec 2017 00:08:40 +0000
Message-ID: <33154.c354377835@nixpkgs.nixlore.dev>
In-Reply-To: <33154@nixpkgs.nixlore.dev>
References: <33154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33154#issuecomment-354377835
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, can't merge this precisely because they drop GTK+2. Xfce that is currently maintained in the tree corresponds to Xfce 4.12 branch, and xfce4-termianal 0.8 follows Xfce 4.13 branch. 

There are some optionally available Xfce packages that use GTK+3, which is why there is `libxfce4ui_gtk3`, for example, but having them around will pose a problem with switching to new Xfce, and I'd rather not add to that problem.

Also mind that these GTK+3 packages are rarely used, because NixOS module `services.xserver.desktopManager.xfce` never pulls them in. One will likely have to setup an overlay or package override to use these packages.

Check out https://github.com/NixOS/nixpkgs/pull/32763, which also has xfce4-terminal 0.8.6. If you see any bugs in currently packaged xfce4-terminal, I will port fixes, just open an issue. I plan to commit complete Xfce 4.13 soon.
