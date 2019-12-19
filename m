From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Thu, 19 Dec 2019 06:00:19 +0000
Message-ID: <74893.rc359697862@nixpkgs.nixlore.dev>
In-Reply-To: <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r359697862
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    autoPatchelf tests examples
> +  '';
> +
> +  meta = with lib; {
> +    description = "Deep Neural Network Library (DNNL)";
> +    homepage = "https://intel.github.io/mkl-dnn/dev_guide_transition_to_dnnl.html";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.x86_64;
```

adds x86 specific extensions to compiler:
```
g++: error: unrecognized command line option '-msse4.1'
g++: error: unrecognized command line option '-msse4.1'
g++: error: unrecognized command line option '-msse4.1'
```
also:
```
  DNNL supports 64 bit platforms only
```
