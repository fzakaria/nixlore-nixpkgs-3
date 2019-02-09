From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Sat, 09 Feb 2019 00:02:21 +0000
Message-ID: <55422.rc255271688@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.3bfff36bdc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r255271688
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    patchelf --set-interpreter ${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2 $out/bin/ethminer
> +  '';
> +
> +meta = with stdenv.lib; {
> +    description = "Ethereum miner with OpenCL, CUDA and stratum support";
> +    homepage = https://github.com/ethereum-mining/ethminer;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with maintainers; [ nand0p ];

please indicate the license
