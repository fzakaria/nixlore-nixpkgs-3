From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] msbuild: init at 15.8
Date: Mon, 26 Nov 2018 18:38:33 +0000
Message-ID: <50842.c441749208@nixpkgs.nixlore.dev>
In-Reply-To: <50842@nixpkgs.nixlore.dev>
References: <50842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50842#issuecomment-441749208
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leo60228  https://github.com/NixOS/nixpkgs/pull/50842#discussion_r236374361
> I don't have a good build machine. Could you see if it still runs without it?

I was actually able to reproduce what @jdanekrh mentioned in the older pr without this change.
> I think I've encountered the same error also. When compiling a project, the compilation would fail with
> 
> ```
>   Microsoft.Common.CurrentVersion.targets(3446, 5): [MSB3491] Could not write lines to file "/Debug/ClientLib.csproj.CoreCompileInputs.cache". Could not find a part of the path "/Debug/ClientLib.csproj.CoreCompileInputs.cache".
>   Microsoft.Common.CurrentVersion.targets(5101, 5): [MSB3191] Unable to create directory "/Debug/". Access to the path "/Debug/" is denied.
> ```
> 
> (it attempts to write to the filesystem root, because a prefix is not set correctly).
> 
> I resolved the same thing by 1) downloading msbuild and unpacking msbuild, 2) setting it in jetbrains.rider in GUI in Use custom MSBuild version to
> 
> ```
> /home/jdanek/Downloads/msbuild/MSBuild.dll
> ```
> 
> and 3) adding to my .bashrc the following
> 
> ```
> export MSBuildExtensionsPath=/home/jdanek/Downloads/msbuild/Extensions
> ```
It went away when I applied it IIRC.
I'll test your new pr, with the latest msbuild, and see if I can reproduce it again.
