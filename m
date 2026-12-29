From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] prowlarr: 3.1.0.5799 -> 3.2.1.5871
Date: Tue, 29 Dec 2026 06:16:44 +0000
Message-ID: <606941.c8176489847@nixpkgs.nixlore.dev>
In-Reply-To: <606941@nixpkgs.nixlore.dev>
References: <606941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606941#issuecomment-8176489847
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229061644.X4Sgq2ShoRIlHvP9GvMt8BRhpXF5E2SwBQJ-8Yijq7w@z>

prowlarr-3.2.1.5871 fails to build on 26.11 -
```
prowlarr> Executing dotnetConfigureHook
prowlarr> The command could not be loaded, possibly because:
prowlarr>   * You intended to execute a .NET application:
prowlarr>       The application 'restore' does not exist or is not a managed .dll or .exe.
prowlarr>   * You intended to execute a .NET SDK command:
prowlarr>       A compatible .NET SDK was not found.
prowlarr> 
prowlarr> Requested SDK version: 10.0.405
prowlarr> global.json file: /build/source-patched/global.json
prowlarr> 
prowlarr> Installed SDKs:
prowlarr> 10.0.404 [/nix/store/4agch6cicwffzc4rr7cldbm0ccrq51ji-dotnet-sdk-10.0.404/share/dotnet/sdk]
prowlarr> 
prowlarr> Install the [10.0.405] .NET SDK or update [/build/source-patched/global.json] to match an installed SDK.
prowlarr> 
prowlarr> Learn about SDK resolution:
prowlarr> https://aka.ms/dotnet/sdk-not-found
```

[Hydra history](https://hydra.nixos.org/job/nixpkgs/release-26.11/prowlarr.x86_64-linux)
