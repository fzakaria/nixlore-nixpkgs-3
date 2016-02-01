From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nix packages for plugins for Jenkins + allow using them in the service config.
Date: Mon, 01 Feb 2016 19:16:32 +0000
Message-ID: <12743.c178137780@nixpkgs.nixlore.dev>
In-Reply-To: <12743@nixpkgs.nixlore.dev>
References: <12743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12743#issuecomment-178137780
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea and the implementation looks sound except for the issue @jgillich mentioned: The hash of the "latest" plugin will change on upstream update. This is partially an upstream issue. The jenkins download server does not link from "latest" to a folder with a fixed version. A folder with a fixed version is created only when the version is no longer latest.

The links should reference the latest stable version exactly. This would be 1.642. This should be a parameter shared between jenkins and the plugins packages.

Then this would have the same build stability as other packages: Builds are reproducible assuming upstream does not switch the build without changing the version.
