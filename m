From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeval: init at 0.7.3
Date: Thu, 04 Oct 2018 20:47:57 +0000
Message-ID: <47692.rc222821902@nixpkgs.nixlore.dev>
In-Reply-To: <47692.rc222802192@nixpkgs.nixlore.dev>
References: <47692@nixpkgs.nixlore.dev> <47692.rc222802192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47692#discussion_r222821902
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubeval/default.nix b/pkgs/applications/networking/cluster/kubeval/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      repo = "kubernetes-json-schema";
> +      rev = "c7672fd48e1421f0060dd54b6620baa2ab7224ba";
> +      sha256 = "0picr3wvjx4qv158jy4f60pl225rm4mh0l97pf8nqi9h9x4x888p";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out/kubernetes-json-schema/master
> +      cp -R . $out/kubernetes-json-schema/master

No, the `--kubernetes-version` option works with the package as written.  Users can validate against many different versions.

These steps copy the entire repository, including schema for all versions, to the folder `kubernetes-json-schema/master`, because the program always adds that to its requests against `$KUBEVAL_SCHEMA_LOCATION.`  For example, if you gave the option `--kubernetes-version 1.6.6`, it would look for schema files at `file://${nix store path for schema package}/kubernetes-json-schema/master/v1.6.6-standalone/`.

The default schema location is `https://raw.githubusercontent.com/garethr`, so the `master` in this path refers to a branch in the garethr/kubernetes-json-schema repository, not in kubernetes.
