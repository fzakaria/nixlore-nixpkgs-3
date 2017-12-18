From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.desktopManager.default ignored
Date: Mon, 18 Dec 2017 12:35:30 +0000
Message-ID: <8352.c352413862@nixpkgs.nixlore.dev>
In-Reply-To: <8352@nixpkgs.nixlore.dev>
References: <8352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8352#issuecomment-352413862
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 `desktopManager.default` option is only there to resolve ambiguity, not to specify desktop manager that you want to install. I think this can be safely closed as now we throw an error if it's invalid:

https://github.com/NixOS/nixpkgs/blob/17.09/nixos/modules/services/x11/desktop-managers/default.nix#L98-L104

@maggesi Is it still an issue?
