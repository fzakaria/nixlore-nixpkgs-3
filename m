From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu: init at 482
Date: Mon, 14 Dec 2020 00:27:16 +0000
Message-ID: <84117.c744097703@nixpkgs.nixlore.dev>
In-Reply-To: <84117@nixpkgs.nixlore.dev>
References: <84117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84117#issuecomment-744097703
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the late reply, got busy over the weekend.

With your diff applied, we're not using QT's `mkDerivation` anymore, but instead the `gcc10Stdenv` one. The big difference here being it not adding `wrapQtAppsHook` to the `nativeBuildInputs` anymore, however we can do this manually as well.

I think the solution I've just pushed is a bit clearer, as we just drop QT's `mkDerivation` all together, instead of overwriting it.

Everything is now running again, and I've updated to the latest version again as well :)
