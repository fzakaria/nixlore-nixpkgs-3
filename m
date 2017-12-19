From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: murrine engine not found when using XFCE
Date: Tue, 19 Dec 2017 21:48:17 +0000
Message-ID: <16268.c352896483@nixpkgs.nixlore.dev>
In-Reply-To: <16268@nixpkgs.nixlore.dev>
References: <16268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16268#issuecomment-352896483
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix can't propagate environment variables from installed packages, so it is not currently possible to fix this issue for user-installed packages. GTK rc files also don't seem to support patching in paths to the engine. However, `environment.systemPackages` case can be solved via `propagatedUserEnvPkgs`.

I'll switch all themes that use custom engines to `propagatedUserEnvPkgs`.
