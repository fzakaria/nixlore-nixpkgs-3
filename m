From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkt: run api service and make socket activatable
Date: Wed, 16 May 2018 13:21:58 +0000
Message-ID: <40534.rc188621927@nixpkgs.nixlore.dev>
In-Reply-To: <40534.rc188211646@nixpkgs.nixlore.dev>
References: <40534@nixpkgs.nixlore.dev> <40534.rc188211646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40534#discussion_r188621927
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rkt.nix b/nixos/modules/virtualisation/rkt.nix
> @@ -39,26 +47,97 @@ in
> [...]
> +          SocketUser = "root";
> +          SocketGroup = "root";
> +          RemoveOnStop = true;
> +        };
>        };
>      };
>  
> +    systemd.tmpfiles.rules = [

Hmm, it is not installed by default. Adding the following to `postInstall` should do it.

```bash
mkdir -p $out/lib/tmpfiles.d
install -Dm644 dist/init/systemd/tmpfiles.d/rkt.conf $out/lib/tmpfiles.d/rkt.conf
```

Taken from https://github.com/rkt/rkt/blob/601d9887c5f3659c0e5f72ce1f839787c55fd1f3/scripts/install-rkt.sh#L57
