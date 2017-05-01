From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Mon, 01 May 2017 15:02:53 +0000
Message-ID: <23620.c298349495@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#issuecomment-298349495
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it look like using qtSubmodule would still make some sense; what is the correct solution then, make qtSubmodule visible from outside the core Qt expression?

I'm not sure; are the full features of `qtSubmodule` really being used here? The submodules are special because upstream requires that all parts of Qt be built at the same time and installed in the same prefix. Of course, that is incompatible with our goal of a separate Nix derivation for each module! The `qtSubmodule` deriver tricks the build system for each submodule into believing that the other submodules are part of the same build. I don't think that is necessary for the installer (because upstream distributes it separately) but I'm not an expert on it.
