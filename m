From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add bazel_jdk10 variant
Date: Mon, 10 Sep 2018 13:34:19 +0000
Message-ID: <46465.rc216322994@nixpkgs.nixlore.dev>
In-Reply-To: <46465.rc216297622@nixpkgs.nixlore.dev>
References: <46465@nixpkgs.nixlore.dev> <46465.rc216297622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46465#discussion_r216322994
X-GitHub-Login: uri-canva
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

Sounds good. Reordered the lines and added a comment to make it clearer which are the straightforward dependencies being passed in and which are parameters to change the output of the derivation.
