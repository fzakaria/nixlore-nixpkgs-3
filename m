From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-shell:init at 2015-05-23
Date: Fri, 17 Jan 2020 09:45:03 +0000
Message-ID: <73192.rc367847586@nixpkgs.nixlore.dev>
In-Reply-To: <73192.patch.7bb1f9b935e8@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev> <73192.patch.7bb1f9b935e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192#discussion_r367847586
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixos-shell/default.nix b/pkgs/tools/package-management/nixos-shell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/bin
> +    GOPATH=$src HOME="." go build -o $out/bin/nixos-shell nixos-shell
> +    '';
> +  meta = with stdenv.lib;{
> +    homepage = "https://github.com/wavewave/nixos-shell" ;
> +    description = "Spawn ephemeral development environments in containers";
> +    license = licenses.free;
> +    platform = platforms.linux;

It should be
```suggestion
    platforms = platforms.linux;
```
