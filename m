From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iaca: init at 3.0, 2.1
Date: Tue, 10 Apr 2018 06:35:52 +0000
Message-ID: <38659.rc180309976@nixpkgs.nixlore.dev>
In-Reply-To: <38659.patch.c9f3e2755381@nixpkgs.nixlore.dev>
References: <38659@nixpkgs.nixlore.dev> <38659.patch.c9f3e2755381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38659#discussion_r180309976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/iaca/2.1.nix b/pkgs/development/tools/iaca/2.1.nix
> @@ -0,0 +1,33 @@
> [...]
> +        $out/bin/iaca
> +  '';
> +  postFixup = ''wrapProgram $out/bin/iaca --set LD_LIBRARY_PATH $out/lib'';
> +  meta = {
> +    description = "Intel Architecture Code Analyzer";
> +    homepage = https://software.intel.com/en-us/articles/intel-architecture-code-analyzer/;
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];

Do you want to maintain this? https://nixos.wiki/wiki/Nixpkgs#Becoming_a_Nixpkgs_maintainer
