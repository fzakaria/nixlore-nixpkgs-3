From: "siers" <siers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform_0_11-full@unstable: can't init providers if version = "> 0"
Date: Thu, 01 Feb 2018 00:13:04 +0000
Message-ID: <34423.c362114570@nixpkgs.nixlore.dev>
In-Reply-To: <34423@nixpkgs.nixlore.dev>
References: <34423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34423#issuecomment-362114570
X-GitHub-Login: siers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @copumpkin

I've solved this issue by appending `_v${version}` to the provider name with a `postBuild` hook.

You can now have correct `version` constraints in your terraform files.

Here's my commit: [siers/nixpkgs/commit/5e5c786](https://github.com/siers/nixpkgs/commit/5e5c786f9e61b828eecb54d76457bc8e66a266bb), maybe you can merge it if you've tested it and it's any good.

It does this:
```diff
diff --git a/pkgs/applications/networking/cluster/terraform/providers/default.nix b/pkgs/applications/networking/cluster/terraform/providers/default.nix
index 72da1dd77d5..cd7749ca3a6 100644
--- a/pkgs/applications/networking/cluster/terraform/providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/providers/default.nix
@@ -11,6 +11,7 @@ let
         inherit owner repo sha256;
         rev = "v${version}";
       };
+      postBuild = "mv go/bin/${repo}{,_v${version}}";
     };
 
   maybeDrv = name: data:                                                                                                                                                                        ```
NOTE: the full path from terraform's releases is of form `terraform-plugin-$PROVIDER_v$VERSION_x4`, but *"The _x4 portion is actually optional and you can safely omit it as long as you know you're building compatible plugins, which is always true right now since protocol version 4 is the only version currently supported."*. [from terraform/issues/15561](https://github.com/hashicorp/terraform/issues/15561)
