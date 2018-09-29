From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Sat, 29 Sep 2018 12:21:36 +0000
Message-ID: <47448.rc221426570@nixpkgs.nixlore.dev>
In-Reply-To: <47448.rc221217983@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev> <47448.rc221217983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#discussion_r221426570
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

> yep, that was my comment there :)

haha, whoops
