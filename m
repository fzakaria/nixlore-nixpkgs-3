From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onesixtyone: init at unstable-2019-12-26
Date: Sat, 21 Mar 2020 07:13:42 +0000
Message-ID: <78609.rc395969496@nixpkgs.nixlore.dev>
In-Reply-To: <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
References: <78609@nixpkgs.nixlore.dev> <78609.patch.da971031ea15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78609#discussion_r395969496
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onesixtyone/default.nix b/pkgs/tools/security/onesixtyone/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    mkdir -p $out/bin
> +    mv onesixtyone $out/bin/onesixtyone
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast SNMP Scanner";
> +    homepage = "https://github.com/trailofbits/onesixtyone";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```

Since the copyright in `onesixtyone.c` gives the option of GPL2 or any later version.
