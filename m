From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: install gsettings schemas
Date: Mon, 11 Nov 2019 15:14:07 +0000
Message-ID: <73222.r314960102@nixpkgs.nixlore.dev>
In-Reply-To: <73222@nixpkgs.nixlore.dev>
References: <73222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73222#pullrequestreview-314960102
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We are intentionally moving the files there to avoid conflict between two different `gschemas.compiled` files. If some application is trying to read the schemas directly, you will need to use `wrapGAppsHook` to make them available to it. See https://nixos.org/nixpkgs/manual/#sec-language-gnome for more information.
