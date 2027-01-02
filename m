From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Sat, 02 Jan 2027 02:02:33 +0000
Message-ID: <498033.c8296338595@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-8296338595
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102020233.Q-NXNMNw1GN4aWcUXVEZ36Y4dkowyFOc2pP3QqFhtcA@z>

I got a bit further and realized that `withWorkloads` is only supposed to be called on an sdk and not a runtime - would it not be better to only add the attribute if `type == "sdk"`?

other than that I'll post the next issue I got stuck on, if this is seen as flooding or not related to this PR, please let me know!

package is available at `github:imnotpoz/nixpkgs/iceshrimp.net#iceshrimp-net`, this is the log I get currently from building it at `96f26cc7e0a101f21419ac1b59a068127f13b8ca`

I was able to build iceshrimp.net on `x86_64-linux` from the same tag with this shell:
```nix
{ pkgs ? import <nixpkgs> {} }: pkgs.mkShell {
    name = "iceshrimp.net";

    packages = with pkgs; [ nuget-to-json ];

    inputsFrom = with pkgs; [ iceshrimp-net ];
}
```
with `nix-shell --arg pkgs 'import ~/Forks/nixpkgs {}'`

log
```
Running phase: unpackPhase↵
@nix { "action": "setPhase", "phase": "unpackPhase" }↵
unpacking source archive /nix/store/gm334z5x53jr9gg29435y6wp3xf729px-Iceshrimp.NET↵
source root is Iceshrimp.NET↵
Running phase: patchPhase↵
@nix { "action": "setPhase", "phase": "patchPhase" }↵
Running phase: configureNuget↵
@nix { "action": "setPhase", "phase": "configureNuget" }↵
Running phase: updateAutotoolsGnuConfigScriptsPhase↵
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }↵
Running phase: configurePhase↵
@nix { "action": "setPhase", "phase": "configurePhase" }↵
Executing dotnetConfigureHook↵
  Determining projects to restore...↵
  Restored /build/Iceshrimp.NET/Iceshrimp.Parsing/Iceshrimp.Parsing.csproj (in 105 ms).↵
  Restored /build/Iceshrimp.NET/Iceshrimp.Shared/Iceshrimp.Shared.csproj (in 105 ms).↵
  Restored /build/Iceshrimp.NET/Iceshrimp.Build/Iceshrimp.Build.csproj (in 156 ms).↵
  Restored /build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj (in 185 ms).↵
  Restored /build/Iceshrimp.NET/Iceshrimp.Backend/Iceshrimp.Backend.csproj (in 231 ms).↵
Finished dotnetConfigureHook↵
Running phase: buildPhase↵
@nix { "action": "setPhase", "phase": "buildPhase" }↵
Executing dotnetBuildHook↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
  Iceshrimp.Parsing -> /build/Iceshrimp.NET/Iceshrimp.Parsing/bin/Release/net10.0/Iceshrimp.Parsing.dll↵
  Iceshrimp.Shared -> /build/Iceshrimp.NET/Iceshrimp.Shared/bin/Release/net10.0/Iceshrimp.Shared.dll↵
  Iceshrimp.Build -> /build/Iceshrimp.NET/Iceshrimp.Build/bin/Release/net10.0/Iceshrimp.Build.dll↵
↵
Build FAILED.↵
↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
/nix/store/hin2v0f5n8j1yv5zdk0xhiizg95nqx5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/sdk/10.0.405/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.FrameworkReferenceResolution.targets(190,5): error NETSDK1084: There is no application host available for the specified RuntimeIdentifier 'browser-wasm'. [/build/Iceshrimp.NET/Iceshrimp.Frontend/Iceshrimp.Frontend.csproj]↵
    0 Warning(s)↵
    4 Error(s)↵
↵
Time Elapsed 00:00:02.44↵
```
I can't find anything online related to this and it feels like my limited dotnet experience here has run out
