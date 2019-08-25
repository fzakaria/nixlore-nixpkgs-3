From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Sun, 25 Aug 2019 12:52:25 +0000
Message-ID: <67232.rc317396970@nixpkgs.nixlore.dev>
In-Reply-To: <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r317396970
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-nspawn-container.xml b/nixos/doc/manual/installation/installing-nspawn-container.xml
> @@ -0,0 +1,32 @@
> [...]
> + <para>
> +  Create a NixOS configuration file <filename>/var/lib/machines/my-container/etc/nixos/configuration.nix</filename>.
> +  The file needs to have at least following options enabled:
> +<programlisting>
> +<xref linkend="opt-boot.isContainer"/> = true;
> +<xref linkend="opt-boot.loader.initScript.enable"/> = true;
> +</programlisting>
> +  If your host uses <command>systemd-networkd</command> to configure the network, you can also enable <xref linkend="opt-networking.useNetworkd"/> to obtain default network configuration for your container.

```suggestion
  If your host uses <command>systemd-networkd</command> to configure the network, you can also enable <xref linkend="opt-networking.useNetworkd"/> to use a default network configuration for your container.
```
