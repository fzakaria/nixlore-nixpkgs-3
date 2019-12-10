From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 02:36:05 +0000
Message-ID: <53843.c563619063@nixpkgs.nixlore.dev>
In-Reply-To: <53843@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#issuecomment-563619063
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just remove `desktopManager.default` and `windowManager.default`, and generate xsession per `desktopManager.default` × `windowManager.default` pair. We already have d×w desktop files, and the xsession file are rather small and most people will not have many such pairs. We could even make `sessionPackage` per `displayManager.session`, which would simplify the modules further.
