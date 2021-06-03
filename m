From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hqemu: init at 2.5.2
Date: Thu, 03 Jun 2021 10:37:29 +0000
Message-ID: <75705.rc644683177@nixpkgs.nixlore.dev>
In-Reply-To: <75705.patch.ce30f2da3d8d@nixpkgs.nixlore.dev>
References: <75705@nixpkgs.nixlore.dev> <75705.patch.ce30f2da3d8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75705#discussion_r644683177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hqemu/default.nix b/pkgs/applications/virtualization/hqemu/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +, hostCpuOnly ? false
> +, hostCpuTargets ? (if hostCpuOnly
> +                    then (stdenv.lib.optional stdenv.isx86_64 "i386-softmmu"
> +                          ++ ["${stdenv.hostPlatform.qemuArch}-softmmu"])
> +                    else null)
> +}:
> +
> +with stdenv.lib;

```suggestion
with lib;
```
