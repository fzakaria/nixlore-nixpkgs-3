From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licenses.ffsl: non-free
Date: Sat, 04 Nov 2017 13:50:49 +0000
Message-ID: <31210.c341898484@nixpkgs.nixlore.dev>
In-Reply-To: <31210@nixpkgs.nixlore.dev>
References: <31210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31210#issuecomment-341898484
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat But there's another problem: currently when one is trying to install an unfree package Nix tells to just add generic `allowUnfree = true` to config and instead it should ask to whitelist the specific license of the package.

Generally people assume that unfree software doesn't have use restrictions, so e.g. one might mistakenly install CC BY-NC-SA licensed package on a corporate server because `allowUnfree = true` is set (say, to install `oraclejre` package).
