From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Wed, 21 Nov 2018 06:19:00 +0000
Message-ID: <50679.c440548329@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-440548329
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that `fetchurl` has a `meta` attribute, so that meta attributes can also be placed on these derivations as well. So I could put the maintainer information there, but there is still no `version` attribute.

However even if I use `fetchurl` it appears that `buildInputs` cannot use such derivations as it expects the `drv.out` to be point to something that is executable either as a directory or as an executable file. It doesn't work when the `drv.out` points to just a normal file.
