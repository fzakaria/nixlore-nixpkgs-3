From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Fri, 28 Sep 2018 11:06:25 +0000
Message-ID: <47448.rc221217983@nixpkgs.nixlore.dev>
In-Reply-To: <47448.patch.86a5535b2fdb@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev> <47448.patch.86a5535b2fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#discussion_r221217983
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  bazelTarget = "//ibazel";
> +
> +  fetchAttrs = {
> +    preBuild = ''
> +      patchShebangs .
> +
> +      # tell rules_go to use the Go binary found in the system
> +      sed -e 's:go_register_toolchains():go_register_toolchains(go_version = "host"):g' -i WORKSPACE

fwiw, you can also use a golang from nixpkgs: https://github.com/bazelbuild/rules_go/issues/1611#issuecomment-409371680
