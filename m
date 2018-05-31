From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 31 May 2018 05:16:35 +0000
Message-ID: <41261.rc191991153@nixpkgs.nixlore.dev>
In-Reply-To: <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev> <41261.patch.612551e1746e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#discussion_r191991153
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/mininet/default.nix b/pkgs/tools/virtualization/mininet/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    ${pyEnv.interpreter} setup.py install --root="/" --prefix=$py
> +  '';
> +
> +  doCheck = false;
> +
> +  buildInputs = [ which help2man ] ++ lib.optional pythonSupport pyEnv;
> +
> +  meta = with lib; {

Would you like to be the maintainer of this packages? In this case, could you add yourself in the maintainer list?
