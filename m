From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Wed, 02 Oct 2019 07:41:04 +0000
Message-ID: <67542.rc330407913@nixpkgs.nixlore.dev>
In-Reply-To: <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r330407913
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  postInstall = ''
> +    rm -r $out/bin   # ctest runner
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform, high performance scoring engine for ML models";
> +    longDescription = ''
> +        ONNX Runtime is a performance-focused complete scoring engine

minor, otherwise it will keep the first 2 spaces
> [a _indented string_] strips from each line a number of spaces equal to the minimal indentation of the string as a whole (disregarding the indentation of empty lines)
https://nixos.org/nix/manual/#idm140737322112112
```suggestion
      ONNX Runtime is a performance-focused complete scoring engine
```
