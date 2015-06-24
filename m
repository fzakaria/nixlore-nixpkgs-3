From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: update to 0.12.3 and build with qt5
Date: Wed, 24 Jun 2015 11:21:52 +0000
Message-ID: <8481.c114835328@nixpkgs.nixlore.dev>
In-Reply-To: <8481@nixpkgs.nixlore.dev>
References: <8481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8481#issuecomment-114835328
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We certainly cannot remove the second line. The `propagatedUserEnvPkgs` is for Qt submodules that have plugins. Even if your package does not use Qt plugins directly, it may be using Qt submodule that uses plugins internally. That is the only way that rule would fire.

Removing `propagatedBuildInputs` will break every library that depends on Qt 5.
