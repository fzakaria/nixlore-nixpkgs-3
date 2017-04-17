From: "kuznero" <kuznero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharp: init at 4.1.7
Date: Mon, 17 Apr 2017 07:01:37 +0000
Message-ID: <24385.rc111712861@nixpkgs.nixlore.dev>
In-Reply-To: <24385.rc111712468@nixpkgs.nixlore.dev>
References: <24385@nixpkgs.nixlore.dev> <24385.rc111712468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24385#discussion_r111712861
X-GitHub-Login: kuznero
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

In this case it might not be critical as `FSharp.Core` of that particular version is used to build a new version of the same library that this package is then producing. So, in a sense when all the versions of NuGet dependencies are listed like this in just one place, it is easier to handle when one will need to upgrade for example.

Please let me know if I misunderstood your comment.
