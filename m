From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add bazel_jdk10 variant
Date: Mon, 10 Sep 2018 12:11:52 +0000
Message-ID: <46465.rc216297622@nixpkgs.nixlore.dev>
In-Reply-To: <46465.patch.d1818ad6b10e@nixpkgs.nixlore.dev>
References: <46465@nixpkgs.nixlore.dev> <46465.patch.d1818ad6b10e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46465#discussion_r216297622
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -3,7 +3,7 @@
>  , which, python, perl, gnused, gnugrep, findutils
>  # Always assume all markers valid (don't redownload dependencies).
>  # Also, don't clean up environment variables.
> -, enableNixHacks ? false
> +, enableNixHacks ? false, build_jdk ? jdk, run_jdk ? jdk

The jdk stuff should go to a newline to not be confused the comment above.
I think camel case is more commonly used for parameters that are meant to be overridden:
`buildJdk` and `runJdk` - then the it is less likely to collide with existing package names.
