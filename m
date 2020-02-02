From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.azure-mgmt-network: 8.0.0 -> 9.0.0
Date: Sun, 02 Feb 2020 16:31:59 +0000
Message-ID: <79038.c581152006@nixpkgs.nixlore.dev>
In-Reply-To: <79038@nixpkgs.nixlore.dev>
References: <79038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79038#issuecomment-581152006
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kamadorueda Since fluidasserts has tests being ran, you could also remove the version constraints. The package should still fail if the api becomes invalidated, for example, the breaking changes in this release are:
```
    Operation ExpressRouteCircuitAuthorizationsOperations.create_or_update has a new signature
    Model ConnectionMonitorParameters has a new signature
```
which I highly doubt your using, seeing as your tool is cross-cloud
