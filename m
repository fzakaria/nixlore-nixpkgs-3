From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: remove dependence on buildFHSUserEnv
Date: Sat, 25 Feb 2017 18:35:12 +0000
Message-ID: <23074.rc103084877@nixpkgs.nixlore.dev>
In-Reply-To: <23074.rc102780290@nixpkgs.nixlore.dev>
References: <23074@nixpkgs.nixlore.dev> <23074.rc102780290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23074#discussion_r103084877
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bin_to_env.patch b/pkgs/development/tools/build-managers/bazel/bin_to_env.patch
> @@ -0,0 +1,207 @@
> [...]
> +--- a/src/test/java/com/google/devtools/build/lib/shell/CommandTest.java	1980-01-01 00:00:00.000000000 -0800
> ++++ b/src/test/java/com/google/devtools/build/lib/shell/CommandTest.java	2017-02-19 15:37:06.022759356 -0800
> +@@ -70,7 +70,7 @@
> +     }
> + 
> +     try {
> +-      new Command(new String[] {"/bin/true", null}).execute();
> ++      new Command(new String[] {"/usr/bin/env", "true", null}).execute();

imo this ought to stay, since it looks like it won't work without the patch.  In theory you could patch in the /nix/store path to bin/true but if it's findable in $PATH then this is probably good enough
