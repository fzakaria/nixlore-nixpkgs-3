From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 20 Feb 2018 07:02:24 +0000
Message-ID: <35127.rc169230535@nixpkgs.nixlore.dev>
In-Reply-To: <35127.rc169172581@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev> <35127.rc169172581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#discussion_r169230535
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
> @@ -36,26 +37,27 @@ in stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace $out/share/openvswitch/scripts/ovs-monitor-ipsec \
> -      --replace "UnixctlServer.create(None)" "UnixctlServer.create(os.environ['UNIXCTLPATH'])"
> -    substituteInPlace $out/share/openvswitch/scripts/ovs-monitor-ipsec \
> -      --replace "self.psk_file" "root_prefix + self.psk_file"
> -    substituteInPlace $out/share/openvswitch/scripts/ovs-monitor-ipsec \
> -      --replace "self.cert_dir" "root_prefix + self.cert_dir"
> -  '';
> +  # ovs-monitor-ipsec removed in ovs: 2b02d770c4cb381ec32cd4b7b1e991c42b448884

Ok. I wanted to make sure I didn't forget some other script in this step. Should I leave the comment about removal of the script in upstream ?
