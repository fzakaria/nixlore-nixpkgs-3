From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvswitch: 2.5.4 -> 2.12.0
Date: Wed, 14 Aug 2019 18:09:22 +0000
Message-ID: <53032.rc314012061@nixpkgs.nixlore.dev>
In-Reply-To: <53032.patch.2011aef629f0@nixpkgs.nixlore.dev>
References: <53032@nixpkgs.nixlore.dev> <53032.patch.2011aef629f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53032#discussion_r314012061
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/lts.nix b/pkgs/os-specific/linux/openvswitch/lts.nix
> @@ -0,0 +1,77 @@
> [...]
> +  postBuild = ''
> +    # fix tests
> +    substituteInPlace xenserver/opt_xensource_libexec_interface-reconfigure --replace '/usr/bin/env python' '${python27.interpreter}'
> +    substituteInPlace vtep/ovs-vtep --replace '/usr/bin/env python' '${python27.interpreter}'
> +  '';
> +
> +  enableParallelBuilding = true;
> +  doCheck = false; # bash-completion test fails with "compgen: command not found"

The same here, since above we are fixing tests and we are disabling them here?
