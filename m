From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-loader: fix search paths, install dev files
Date: Thu, 27 Oct 2016 08:27:47 +0000
Message-ID: <19920.rc85288872@nixpkgs.nixlore.dev>
In-Reply-To: <19920.patch.2195f832e286@nixpkgs.nixlore.dev>
References: <19920@nixpkgs.nixlore.dev> <19920.patch.2195f832e286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19920#discussion_r85288872
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,52 +1,71 @@
> [...]
> +    mkdir -p "$out/lib"
> +    cp layers/lib* loader/libvulkan.so* libs/vkjson/libvkjson.a "$out/lib"
> +
> +    mkdir -p $out/share/vulkan/explicit_layer.d
> +    for FILE in layers/*.json; do # */
> +      jq ".layer.library_path = \"$out/lib/\" + .layer.library_path[2:]" < $FILE > tmp.json
> +      mv tmp.json $FILE
> +    done

It might be a good idea to have a comment here explaining what's going on.
