From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: 2.5.4 -> 2.12.0
Date: Thu, 15 Aug 2019 08:33:38 +0000
Message-ID: <53032.rc314218837@nixpkgs.nixlore.dev>
In-Reply-To: <53032.rc314011669@nixpkgs.nixlore.dev>
References: <53032@nixpkgs.nixlore.dev> <53032.rc314011669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53032#discussion_r314218837
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
> @@ -36,27 +37,13 @@ in stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace xenserver/opt_xensource_libexec_interface-reconfigure --replace '/usr/bin/env python' '${python27.interpreter}'
> -    substituteInPlace vtep/ovs-vtep --replace '/usr/bin/env python' '${python27.interpreter}'
> +    substituteInPlace xenserver/opt_xensource_libexec_interface-reconfigure --replace '/usr/bin/env python' '${python.interpreter}'
> +    substituteInPlace vtep/ovs-vtep --replace '/usr/bin/env python' '${python.interpreter}'
>    '';
>  
>    enableParallelBuilding = true;
>    doCheck = false; # bash-completion test fails with "compgen: command not found"

I just replaced python in the previous code. I guess there was work to try make the test run but in was aborted in the end... Should we comment out the tests if someone wants to pickup the work later or delete the whole thing ?
