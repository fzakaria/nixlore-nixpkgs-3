From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: disable openstack support by default
Date: Wed, 03 May 2017 12:59:34 +0000
Message-ID: <25481.rc114537085@nixpkgs.nixlore.dev>
In-Reply-To: <25481.patch.064f8a0555c3@nixpkgs.nixlore.dev>
References: <25481@nixpkgs.nixlore.dev> <25481.patch.064f8a0555c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25481#discussion_r114537085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
> @@ -20,20 +21,24 @@ python2Packages.buildPythonApplication rec {
> [...]
> +    ]
> +    ++ optional openstackSupport glanceclient;
>  
>    patchPhase = ''
> -    sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py
>      sed -i "/'install_egg_info'/d" setup.py
> +  '' + optionalString openstackSupport ''
> +    sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py

don't know if this is correct, but since virtinst was mentioned...
