From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rgp: init at 1.7.0.29
Date: Wed, 01 Apr 2020 13:26:30 +0000
Message-ID: <79343.rc401613121@nixpkgs.nixlore.dev>
In-Reply-To: <79343.rc401602326@nixpkgs.nixlore.dev>
References: <79343@nixpkgs.nixlore.dev> <79343.rc401602326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79343#discussion_r401613121
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/GPUOpen-Tools/radeon_gpu_profiler/releases/download/v${lib.versions.majorMinor version}/RadeonGPUProfiler_${version}.tgz";
> +    sha256 = "d7d4aa92231796a509dfcf92e9618cac98ae6572c12efd0871eb43afa4e8240a";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> +
> +  buildInputs = with pkgs; [

In case you're curious, here is some discussion about why this didn't cause an error: https://logs.nix.samueldr.com/nixos-dev/2020-04-01#3255268;
