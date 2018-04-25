From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: reduce closure size
Date: Wed, 25 Apr 2018 11:56:57 +0000
Message-ID: <39254.rc184031580@nixpkgs.nixlore.dev>
In-Reply-To: <39254.rc184011330@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev> <39254.rc184011330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254#discussion_r184031580
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -22,7 +22,7 @@ in pythonPackages.buildPythonApplication rec {
>        --replace 'self.init_system = ""' 'self.init_system = "systemd"'
>  
>      substituteInPlace cloudinit/config/cc_growpart.py \
> -      --replace 'util.subp(["growpart"' 'util.subp(["${cloud-utils}/bin/growpart"'
> +      --replace 'util.subp(["growpart"' 'util.subp(["${e2fsprogs}/bin/growpart"'

hmmm... arf. I did a mistake somewhere. `growpart` doesn't come with `e2fsprogs`. So I close this PR and my apologies...
