From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnet-sdk build fails. Access denied to obj/ in /nix/store/XXX/XXX/obj/
Date: Tue, 09 Jul 2019 05:04:09 +0000
Message-ID: <64466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64466
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to build a dotnet package and the build is failing because dotnet is denied access to obj/. 


### Steps to reproduce
package used
https://github.com/kcalvinalvin/calvin-nix-conf/tree/master/pkgs/NBXplorer


## Technical details
Generating MSBuild file /nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-NBXplorer/NBXplorer.Client/obj/NBXplorer.Client.csproj.nuget.g.props.                             
/nix/store/2nhws4j7h28iyplsdhn0p29harwlbhyz-dotnet-sdk-2.2.103/sdk/2.2.103/NuGet.targets(114,5): error : Access to the path '/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-
NBXplorer/NBXplorer.Client/obj' is denied. [/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-NBXplorer/NBXplorer.sln]                                                        
/nix/store/2nhws4j7h28iyplsdhn0p29harwlbhyz-dotnet-sdk-2.2.103/sdk/2.2.103/NuGet.targets(114,5): error :   Permission denied [/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj
-NBXplorer/NBXplorer.sln]
Generating MSBuild file /nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-NBXplorer/NBXplorer.Client/obj/NBXplorer.Client.csproj.nuget.g.props.                             
/nix/store/2nhws4j7h28iyplsdhn0p29harwlbhyz-dotnet-sdk-2.2.103/sdk/2.2.103/NuGet.targets(114,5): error : Access to the path '/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-
NBXplorer/NBXplorer.Client/obj' is denied. [/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj-NBXplorer/NBXplorer.sln]                                                        
/nix/store/2nhws4j7h28iyplsdhn0p29harwlbhyz-dotnet-sdk-2.2.103/sdk/2.2.103/NuGet.targets(114,5): error :   Permission denied [/nix/store/vwa04mv982xiz03gxvi780pi6pgzzykj
-NBXplorer/NBXplorer.sln]
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64466
