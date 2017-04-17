From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: init at 4.1.7
Date: Mon, 17 Apr 2017 06:56:40 +0000
Message-ID: <24385.rc111712468@nixpkgs.nixlore.dev>
In-Reply-To: <24385.patch.a0466f7f226b@nixpkgs.nixlore.dev>
References: <24385@nixpkgs.nixlore.dev> <24385.patch.a0466f7f226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24385#discussion_r111712468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fsharp41/default.nix b/pkgs/development/compilers/fsharp41/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    substituteInPlace src/fsharp/Fsc-proto/Fsc-proto.fsproj --replace "<FSharpCoreOptSigFiles Include=\"\$(FSharpCoreLkgPath)\\FSharp.Core.xml\" />" ""
> +
> +    rm -rf packages
> +    mkdir packages
> +
> +    ln -s ${dotnetPackages.FsCheck262}/lib/dotnet/FsCheck packages/FsCheck.2.6.2
> +    ln -s ${dotnetPackages.FSharpCompilerTools}/lib/dotnet/FSharp.Compiler.Tools packages/FSharp.Compiler.Tools.4.1.4
> +    ln -s ${dotnetPackages.FSharpCore}/lib/dotnet/FSharp.Core/ packages/FSharp.Core.4.0.0.1

Would it not be easier for future updates to leave version number here?
```
ln -s ${dotnetPackages.FSharpCore}/lib/dotnet/FSharp.Core/ packages/FSharp.Core.${dotnetPackages.FSharpCore.version}
```
