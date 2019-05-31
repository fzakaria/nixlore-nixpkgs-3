From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-gui: revert part of 2e359d9
Date: Fri, 31 May 2019 08:29:59 +0000
Message-ID: <62261.rc289300549@nixpkgs.nixlore.dev>
In-Reply-To: <62261.patch.5aa33504da57@nixpkgs.nixlore.dev>
References: <62261@nixpkgs.nixlore.dev> <62261.patch.5aa33504da57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62261#discussion_r289300549
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubikey-manager-qt/default.nix b/pkgs/tools/misc/yubikey-manager-qt/default.nix
> @@ -52,6 +52,8 @@ in stdenv.mkDerivation rec {
>      buildPythonPath "$pythonPath"
>  
>      wrapProgram $out/bin/ykman-gui \
> +      --prefix LD_PRELOAD : "${yubikey-personalization}/lib/libykpers-1.so" \

Not quite sure if macOS will be ever supported but this would help in case:

```suggestion
      --prefix LD_PRELOAD : "${yubikey-personalization}/lib/libykpers-1${stdenv.hostPlatform.extensions.sharedLibrary}" \
```
