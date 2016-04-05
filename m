From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-only packages in nixpkgs
Date: Tue, 05 Apr 2016 07:36:47 +0000
Message-ID: <13402.c205702334@nixpkgs.nixlore.dev>
In-Reply-To: <13402@nixpkgs.nixlore.dev>
References: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402#issuecomment-205702334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To do this, we would probably need some changes in nix itself, as IMO nixpkgs can't detect during evaluation whether a package is built as a dependency or to be installed directly. To be more general, we could just add 
`meta.dontInstall = "message explaining why you probably don't want to install it";` 
(perhaps with a different name :) and leave deciding the value of that to the nixpkgs layer. If we wanted to support this on `nix-env -i /nix/store/some-package`, things would get more complex. 

Still, for the particular (non-)nixos case, I'm not certain how should nix(pkgs) decide whether it runs on nixos or not. (This might also be helpful wrt. using `nixpkgs.config` from `configuration.nix`.)

> I think having Apache in your systemPackages can sometimes be useful, though. If only for ab…

I imagine `nix-env` would abort with a warning, but you could force it by some setting (env var might be easiest as it could be read by nixpkgs directly).
