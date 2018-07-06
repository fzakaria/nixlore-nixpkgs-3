From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Fri, 06 Jul 2018 14:31:15 +0000
Message-ID: <43018.rc200671479@nixpkgs.nixlore.dev>
In-Reply-To: <43018.patch.9059b5227114@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev> <43018.patch.9059b5227114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#discussion_r200671479
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix b/pkgs/development/tools/build-managers/bazel/bazel-deps/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +          popd
> +        done
> +        for file_to_delete in "''${files_to_delete[@]}"; do
> +          rm "$file_to_delete"
> +        done
> +        find . -type d -empty -delete
> +      popd
> +    '';

Could you add some Bash comments that explain the goals of this `preInstall`?
