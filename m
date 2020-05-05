From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] More flexible systemd expression for minimal builds
Date: Tue, 05 May 2020 15:01:26 +0000
Message-ID: <72802.rc420178878@nixpkgs.nixlore.dev>
In-Reply-To: <72802.patch.a80a7197a5c2@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev> <72802.patch.a80a7197a5c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802#discussion_r420178878
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,35 +1,75 @@
> [...]
> +, withLogind ? true
> +, withHostnamed ? true
> +, withLocaled ? true
> +, withNetworkd ? true
> +, withTimedated ? true
> +, withTimesyncd ? true
> +, withHwdb ? true
> +, withEfi ? stdenv.hostPlatform.isEfi

I suppose it should be
```suggestion
, withEfi ? stdenv.targetPlatform.isEfi
```
to also fix #86644
