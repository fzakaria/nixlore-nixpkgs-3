From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add preferLocalBuild=true; on derivations for config files and closureInfo
Date: Fri, 23 Nov 2018 15:38:16 +0000
Message-ID: <50504.c441270511@nixpkgs.nixlore.dev>
In-Reply-To: <50504@nixpkgs.nixlore.dev>
References: <50504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50504#issuecomment-441270511
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the reason seems that the installer uses the installation medium's store as a substituter:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-install.sh#L95-L97
so if we add `allowSubstitutes = false` on some derivation, then nixos-install will need to build it even if it is present on the live media, which usually requires internet access.
Therefore, `allowSubstitutes = false` seems to do more harm than good. I think the PR can be merged as it (ie adding only `preferLocalBuild = true;`).
