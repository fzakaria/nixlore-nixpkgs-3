From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Fri, 28 Sep 2018 07:12:03 +0000
Message-ID: <47448.rc221159674@nixpkgs.nixlore.dev>
In-Reply-To: <47448.patch.86a5535b2fdb@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev> <47448.patch.86a5535b2fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#discussion_r221159674
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bazel-watcher/default.nix b/pkgs/development/tools/bazel-watcher/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      # Remove all built in external workspaces, Bazel will recreate them when building
> +      rm -rf $bazelOut/external/{bazel_tools,\@bazel_tools.marker}
> +      rm -rf $bazelOut/external/{embedded_jdk,\@embedded_jdk.marker}
> +      rm -rf $bazelOut/external/{go_sdk,\@go_sdk.marker}
> +      rm -rf $bazelOut/external/{local_*,\@local_*}
> +    '';
> +
> +    sha256 = "0m7sjlbhg3p3l3mhs5smd28mj3zyzf6jrk3dgg0mjfb3zwfnfz32";

If you're sure this hash was correct at the time, this derivation is not stable. I immediately got a hash mismatch here.
