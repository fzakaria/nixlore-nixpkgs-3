From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Fri, 02 Aug 2019 17:09:29 +0000
Message-ID: <43680.c517777493@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-517777493
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jdanekrh  I'm actually blocked by this error message on vscode:
````
Microsoft.Build.Exceptions.InvalidProjectFileException: The imported project "/nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27/lib/mono/xbuild/15.0/Microsoft.Common.props" was not found. Confirm that the path in the <Import> declaration is correct, and that the file exists on disk.  /nix/store/ibsaidfbhyw1nwwggh6slqh6zqc2dfmx-dotnet-sdk-2.2.203/sdk/2.2.203/Sdks/Microsoft.NET.Sdk/Sdk/Sdk.props
````
Where the directory `15.0` doesn't exist in my mono installation path. I am assuming that msbuild 15.x would solve my problem, but I could be wrong, since the path is referencing `xbuild` instead.

Here's the same issue report in OmniSharp: https://github.com/OmniSharp/omnisharp-vscode/issues/3180. The workaround reported there is to directly edit the `Sdk.props` file and hard code the file path.
