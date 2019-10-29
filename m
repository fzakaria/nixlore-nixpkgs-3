From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezor-udev-rules: init at unstable-2019-07-17
Date: Tue, 29 Oct 2019 11:02:08 +0000
Message-ID: <72089.rc340010516@nixpkgs.nixlore.dev>
In-Reply-To: <72089.patch.d124858efebc@nixpkgs.nixlore.dev>
References: <72089@nixpkgs.nixlore.dev> <72089.patch.d124858efebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72089#discussion_r340010516
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trezor-udev-rules/default.nix b/pkgs/os-specific/linux/trezor-udev-rules/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    substituteInPlace 51-trezor.rules \
> +      --replace 'GROUP="plugdev"' 'GROUP="trezord"' \
> +      --replace ', TAG+="udev-acl"' ""
> +    cp 51-trezor.rules $out/lib/udev/rules.d/51-trezor.rules
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "udev rules for Trezor";

```suggestion
    description = "Udev rules for Trezor";
```

as per https://nixos.org/nixpkgs/manual/#chap-meta
