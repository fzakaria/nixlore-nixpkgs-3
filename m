From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Plasma 5] Reverse/natural scrolling doesn't stick
Date: Fri, 21 Dec 2018 21:56:50 +0000
Message-ID: <51875.c449508157@nixpkgs.nixlore.dev>
In-Reply-To: <51875@nixpkgs.nixlore.dev>
References: <51875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51875#issuecomment-449508157
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.libinput.naturalScrolling` configures scrolling at the startup of the X server. Since a certain KDE release, KDE applies its setting on the KDE startup, and then `libinput.naturalScrolling` indeed is not relevant. It might be that an unrelated program disables natural scrolling concurrently with KDE enabling it…

EDIT: I used to enable natural scrolling in `configuration.nix`, then after updating KDE had to enable it in KDE settings, and did not have issues since then.
