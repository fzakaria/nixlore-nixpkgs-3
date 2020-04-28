From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libpsm2: init at 11.2.156
Date: Tue, 28 Apr 2020 08:58:06 +0000
Message-ID: <85920.rc416447721@nixpkgs.nixlore.dev>
In-Reply-To: <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
References: <85920@nixpkgs.nixlore.dev> <85920.patch.e243bdfb9cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85920#discussion_r416447721
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libpsm2/default.nix b/pkgs/os-specific/linux/libpsm2/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rmdir $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/intel/opa-psm2;
> +    description = "The PSM2 library supports a number of fabric media and stacks";
> +    license = stdenv.lib.licenses.gpl2;
> +    platforms = platforms.linux;

Is this intended to run on anything other than x86?
 ```suggestion
    platforms = [ "x86_64-linux" ];
```
