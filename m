From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] numatop: init at 2.1
Date: Sun, 14 Apr 2019 18:53:28 +0000
Message-ID: <59501.rc275169303@nixpkgs.nixlore.dev>
In-Reply-To: <59501.patch.49ed37b4f31e@nixpkgs.nixlore.dev>
References: <59501@nixpkgs.nixlore.dev> <59501.patch.49ed37b4f31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59501#discussion_r275169303
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/numatop/default.nix b/pkgs/os-specific/linux/numatop/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ numactl ncurses ];
> +  checkInputs = [ check ];
> +
> +  doCheck  = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "observation tool for runtime memory locality characterization and analysis of processes and threads running on a NUMA system";

```suggestion
    description = "Tool for runtime memory locality characterization and analysis of processes and threads on a NUMA system";
```
