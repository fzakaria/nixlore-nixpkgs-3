From: "Steell" <Steell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: init at 100600401
Date: Tue, 25 Jun 2019 13:31:06 +0000
Message-ID: <63551.rc297188916@nixpkgs.nixlore.dev>
In-Reply-To: <63551.rc297050691@nixpkgs.nixlore.dev>
References: <63551@nixpkgs.nixlore.dev> <63551.rc297050691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63551#discussion_r297188916
X-GitHub-Login: Steell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-server/default.nix b/pkgs/servers/roon-server/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonServer
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RoonAppliance
> +    ln -sf $out/opt/RoonMono/bin/mono-sgen $out/opt/RoonMono/bin/RAATServer
> +
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''

It does not:
```
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/RoonMono/lib/libMonoSupportW.so
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/RoonMono/lib/libmono-btls-shared.so
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/RoonMono/lib/libMonoPosixHelper.so
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/RoonMono/bin/mono-sgen
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/Appliance/libroonsearch.so
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/Appliance/processreaper
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/Appliance/libroonmedia.so
searching for dependencies of /nix/store/vfzdfsc4i8haj3kfx3vxaw1sgx18rxw0-roon-server/opt/Appliance/check_alsa
  libasound.so.2 -> not found!
```
