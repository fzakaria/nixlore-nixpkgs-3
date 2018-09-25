From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] can-isotp: init at 20180629
Date: Tue, 25 Sep 2018 04:18:49 +0000
Message-ID: <45767.rc220054681@nixpkgs.nixlore.dev>
In-Reply-To: <45767.patch.551d20377585@nixpkgs.nixlore.dev>
References: <45767@nixpkgs.nixlore.dev> <45767.patch.551d20377585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45767#discussion_r220054681
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/can-isotp/default.nix b/pkgs/os-specific/linux/can-isotp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +  
> +  meta = with stdenv.lib; {
> +    description = "Kernel module for ISO-TP (ISO 15765-2)";
> +    homepage = "https://github.com/hartkopp/can-isotp";
> +    license = licenses.bsd3;

The [license](https://github.com/hartkopp/can-isotp/blob/master/COPYING) for this thing seems a lot more complicated than just being BSD3. It looks like GPL2 might be more appropriate in the context it is being included?
