From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 11 Nov 2019 15:31:29 +0000
Message-ID: <73223.c552491831@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-552491831
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I don't have time to review this rn, but I'll do so later. In the meantime: `CapabilityBoundingSet` is a set of capabilities the service **may** have at some point, this includes setuid or setcap gained capabilities.
`AmbientCapabilities` is a set of capabilities the service will just get when spawned and not running as root

Example: If your service wants to bind a privileged port (< 1024), and is **not** running as root, you need to add `CAP_NET_BIND_SERVICE` to CapabilityBoundingSet (because the process will need it at some point) and AmbientCapabilities (because the process is not running as root and would otherwise not have it).
