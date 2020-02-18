From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.15.7 -> 0.16.4
Date: Tue, 18 Feb 2020 15:31:01 +0000
Message-ID: <80163.rc380747099@nixpkgs.nixlore.dev>
In-Reply-To: <80163.rc379747477@nixpkgs.nixlore.dev>
References: <80163@nixpkgs.nixlore.dev> <80163.rc379747477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80163#discussion_r380747099
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -58,32 +38,34 @@ let
> [...]
>  
> +  # Compile web assembly with emscripten. The --debug flag prevents us from
> +  # minifying the JavaScript; passing it allows us to side-step more Node
> +  # JS dependencies for installation.
> +  preBuild = ''
> +    HOME=/tmp
> +    bash ./script/build-wasm --debug
> +  '';

Let’s add an option to make the web-ui optional.
