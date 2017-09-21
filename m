From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 21 Sep 2017 07:32:09 +0000
Message-ID: <29628.rc140167516@nixpkgs.nixlore.dev>
In-Reply-To: <29628.patch.0d07dbe6a1de@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev> <29628.patch.0d07dbe6a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#discussion_r140167516
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/linuxkit-builder/default.nix b/pkgs/build-support/vm/linuxkit-builder/default.nix
> @@ -0,0 +1,289 @@
> [...]
> +    #!/usr/bin/env bash
> +    if [[ \$EUID -ne 0 ]]; then
> +      echo "This script should be executed as root." 1>&2
> +      exit 1
> +    fi
> +    chown root $HOME/.nixpkgs/linuxkit-builder/key
> +    ssh-keygen -R '[localhost]:${hostPort}'
> +    ssh-keyscan -t ecdsa-sha2-nistp256 -p ${hostPort} localhost >> /var/root/.ssh/known_hosts

On nixos this returns nothing:
```
$ ssh-keyscan -t ecdsa-sha2-nistp256 localhost
# localhost:22 SSH-2.0-OpenSSH_7.5
```

while 

```console
$ ssh-keyscan -t ed25519 localhost
# localhost:22 SSH-2.0-OpenSSH_7.5
localhost ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDIWYJWReBSOb7XZ+taCH7UlshY8Fysubm9PNGzAiGS/8NpRSZcdLaWxroJ0dF6EpSw1o8eeO6by3DkduYxVFnQwwhGvOmYfaGTqYDxSBnBr0L9hgOBSd4HEIdDgs9pFoWVQaXMy+lueV5AiK8dtmtwXs8C8O/hvz80P15MtMCYRu1UhJW3u40zR5TWbVxXDNkAd3kBvuTRznd1fVJTJAp2S1/yR8Rhx15x+w0ty7X9he5C99kAcPJi5ofe/M2xWkWB66iprvljSSl7wEVSOSKbl0uFbsy8d7utLilIAN4yBQ01aErJkpTpteRakSU6G0D+MR1NPqXIoieu4weKcQ7aXbnBe8YOOxWooAdjQ6oSqqyWvAOI3I69N0rlelzcm800w14pk6c+K4bKq+Ds/NHYbu6HEkTluvhtP3aRkEtPBis6H+wV6lREXI9ko3uCi+Bydyg+pDl8ti0LWKRECHKTJ9fu7pabE+CSBSRrNUFuC43UQWMjLHs1R1ec6TW1+McyOvOxaQF4KoBnLYzRMcq+muno6kS66R/oJnpflKH7xrG0wnk1hxGmhiMroExTINMcwt7EzvON4rwT1Jwmsxm2M+0Kpj0iGCQIQ34z1d5nwK3QOXD9hbqdqkFFPn7fBZgHhjWOotk9evxq9nHKh+xS50mqBoyrmv+xsE/txRbemQ==
# localhost:22 SSH-2.0-OpenSSH_7.5
# localhost:22 SSH-2.0-OpenSSH_7.5
localhost ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM0sA09EdzAF25+oVGyMamLmsXrl4oIx6/endHqZ9lBa
$ ssh-keyscan -t ed25519 localhost
# localhost:22 SSH-2.0-OpenSSH_7.5
localhost ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIM0sA09EdzAF25+oVGyMamLmsXrl4oIx6/endHqZ9lBa
```

So apple is still on nist ciphers by default here?
