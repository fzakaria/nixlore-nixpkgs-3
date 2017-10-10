From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: always set up the basic Nix env during shell initialization
Date: Tue, 10 Oct 2017 22:01:47 +0000
Message-ID: <30284.rc143864771@nixpkgs.nixlore.dev>
In-Reply-To: <30284.rc143861900@nixpkgs.nixlore.dev>
References: <30284@nixpkgs.nixlore.dev> <30284.rc143861900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30284#discussion_r143864771
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -35,25 +35,55 @@ let
> [...]
> +      set -l nix_env_setup
> +      # If we have a configuration provided by a NixOS or Nix-Darwin administrator, prefer it.
> +      if test -f /etc/nix/support/set-environment.sh
> +        set nix_env_setup /etc/nix/support/set-environment.sh
> +      else
> +        set -l common_prefix @NIX_STORE/../var/nix/profiles/default/etc/profile.d
> +        set -l script_selection nix.sh
> +a

This patch gets things running smoothly for me:

```diff
diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 39235f96d6..30362d7e08 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -57,9 +57,9 @@ let
       if test -f /etc/nix/support/set-environment.sh
         set nix_env_setup /etc/nix/support/set-environment.sh
       else
-        set -l common_prefix @NIX_STORE/../var/nix/profiles/default/etc/profile.d
+        set -l common_prefix @NIX_STORE@/../var/nix/profiles/default/etc/profile.d
         set -l script_selection nix.sh
-a
+
         string match -q (${coreutils}/bin/uname) Darwin
         # Use `set -U nix_on_darwin_no_daemon` to tell Fish to use the single-user mode script instead
         and not set -q nix_on_darwin_no_daemon
```
