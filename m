From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Tue, 01 Oct 2019 17:52:30 +0000
Message-ID: <67542.rc330191245@nixpkgs.nixlore.dev>
In-Reply-To: <67542.rc317923939@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.rc317923939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r330191245
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rm -r $out/bin   # ctest runner
> +    rm -r $dev/lib/  # protobuf artifacts, avoid false duplicates
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform, high performance scoring engine for ML models ";
> +    longDescription = ''
> +        ONNX Runtime is a performance-focused complete scoring engine

oh wait, I am sure because of how the "lines" type in nixpkgs works... all preceding whitespace accross each line gets truncated. https://nixos.wiki/wiki/Nix_Expression_Language#Types
