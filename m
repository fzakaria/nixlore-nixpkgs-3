From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh does not source set-environment when run as a non-login shell
Date: Thu, 24 Nov 2016 10:48:44 +0000
Message-ID: <20548.c262746859@nixpkgs.nixlore.dev>
In-Reply-To: <20548@nixpkgs.nixlore.dev>
References: <20548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20548#issuecomment-262746859
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes we cannot generate "/etc/zshenv" from "pkgs.zsh", this has to be done by a module.
The default zshrc there is a file in the package itself: https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/zsh/default.nix#L36

Maybe zshenv could be added here as well, which then sources the file from `system.build.setEnvironment`
