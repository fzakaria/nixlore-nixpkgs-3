From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Tue, 17 Jul 2018 18:28:20 +0000
Message-ID: <43680.c405681882@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-405681882
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix didn't work, it should be pretty simple to fix, though. Can someone with a machine better at compilation try to fix this? Just try to compile any C# application. Here's the error:
```
/nix/store/j7ka048scndzwcv9qqsgq8iv5iqd06gg-msbuild-15.6/usr/lib/mono/msbuild/15.0/bin/Sdks/Microsoft.NET.Sdk/Sdk/Sdk.props(29,3): error MSB4019: The imported project "/nix/store/2x5v6ph7c54cqhzld9kpnpwzqhyzxccb-mono-5.8.0.108/lib/mono/xbuild/15.0/Microsoft.Common.props" was not found. Confirm that the path in the <Import> declaration is correct, and that the file exists on disk. [/home/leo60228/Everest.InstallerX/Everest.InstallerX.Desktop/Everest.InstallerX.Desktop.csproj]
```
The failed fix was to symlink that in Mono's postInstall, as that directory is there in Mono, just at a different path.
