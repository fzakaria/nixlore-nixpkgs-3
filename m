From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: use it for some more packages
Date: Mon, 04 Dec 2017 17:05:50 +0000
Message-ID: <32210.c349029653@nixpkgs.nixlore.dev>
In-Reply-To: <32210@nixpkgs.nixlore.dev>
References: <32210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32210#issuecomment-349029653
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Thank you!

> I am not familiar with libreoffice packaging, though.
> Cannot test the libreoffice one.

/cc @viric @7c6f434c 
Notes for libreoffice changes:
- gsettings_desktop_schemas is propagated by gtk3 after https://github.com/NixOS/nixpkgs/pull/31891
- wrapGAppsHook  is needed instead of `wrapProgram --prefix XDG_DATA_DIRS "$out/share:$GSETTINGS_SCHEMAS_PATH"` for https://github.com/NixOS/nixpkgs/issues/31293#issuecomment-344533496 https://github.com/NixOS/nixpkgs/blob/73746502d80878780a771a3d8d56fed071016ca4/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L29-L31
