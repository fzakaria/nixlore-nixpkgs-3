From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking: fix setting MAC Address and MTU in networkd, fix tests
Date: Mon, 13 Apr 2020 19:12:58 +0000
Message-ID: <85170.rc407661592@nixpkgs.nixlore.dev>
In-Reply-To: <85170.patch.cddc7a28b825@nixpkgs.nixlore.dev>
References: <85170@nixpkgs.nixlore.dev> <85170.patch.cddc7a28b825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85170#discussion_r407661592
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
> @@ -94,7 +94,12 @@ in
>            address = forEach (interfaceIps i)
>              (ip: "${ip.address}/${toString ip.prefixLength}");
>            networkConfig.IPv6PrivacyExtensions = "kernel";
> -        } ];
> +          linkConfig = optionalAttrs ( i.macAddress != null) {

```suggestion
          linkConfig = optionalAttrs (i.macAddress != null) {
```

Just a nitpick
