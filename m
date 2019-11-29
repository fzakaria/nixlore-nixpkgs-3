From: "dicearr" <dicearr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: android licenses
Date: Fri, 29 Nov 2019 09:39:21 +0000
Message-ID: <67661.rc352049042@nixpkgs.nixlore.dev>
In-Reply-To: <67661.patch.3481182b31f5@nixpkgs.nixlore.dev>
References: <67661@nixpkgs.nixlore.dev> <67661.patch.3481182b31f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67661#discussion_r352049042
X-GitHub-Login: dicearr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -254,6 +257,10 @@ rec {
>        do
>            ln -s $i $out/bin
>        done
> +
> +      # create license files in top sdk path
> +      mkdir $out/licenses
> +      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/licenses/${k}") licenses))}

I don't know what is your use case. I have spent some time this week playing with this PR trying to run a React Native project. In the end it turned out that for my project I didn't need any special license, it was enough with `config.android_sdk.accept_license = true`.

In any case, when using this branch I realized that the `licenses` folder is created in the root of the package. However, the SDK is inside `libexec/android-sdk` so there is no way to configure `$ANDROID_HOME` so both the licenses and the tools are found. I think that the `licenses` folder should be inside the SDK folder.

```diff
-      mkdir $out/licenses
-      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/licenses/${k}") licenses))}
+      ${builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (k: v: "echo -e '\n${v}' > $out/libexec/sdk-manager/licenses/${k}") licenses))}
```
