From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp: Unable to locate theme engine in module_path: "adwaita",
Date: Sat, 04 May 2019 16:35:01 +0000
Message-ID: <60918.c489342494@nixpkgs.nixlore.dev>
In-Reply-To: <60918@nixpkgs.nixlore.dev>
References: <60918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60918#issuecomment-489342494
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you would need to install it globally, so that GTK can find it under `/run/current-system/sw/lib/gtk-2.0/`. Alternately, adding it to `GTK_PATH` env var should also work.

https://github.com/NixOS/nixpkgs/blob/1330269c1556e5600b1ea11061712cf649e72d4f/pkgs/applications/networking/remote/citrix-receiver/default.nix#L187
