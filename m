From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin.dde-file-manager: init at 4.8.6.2
Date: Sun, 19 May 2019 20:34:17 +0000
Message-ID: <61366.c493789382@nixpkgs.nixlore.dev>
In-Reply-To: <61366@nixpkgs.nixlore.dev>
References: <61366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61366#issuecomment-493789382
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm betting that it's this https://github.com/linuxdeepin/dde-file-manager/blob/1060a4046fc1286566e092f6ec5c4357735f3ecb/dde-file-manager-lib/controllers/appcontroller.cpp#L370
and `dtkwidget` depends on `deepin-desktop-schemas`. But you obviously can't wrap a library.

Also think in other places you will see this crash if the application isn't wrapped with `deepin-desktop-schemas`.
