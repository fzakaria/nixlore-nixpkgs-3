From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: Add more lockdown options
Date: Thu, 17 Dec 2026 12:27:31 +0000
Message-ID: <471670.c7805910561@nixpkgs.nixlore.dev>
In-Reply-To: <471670@nixpkgs.nixlore.dev>
References: <471670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471670#issuecomment-7805910561
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to add more context to this, i applied the following and its has been running fine for a few weeks now

```
      AmbientCapabilities = "CAP_NET_BIND_SERVICE";
      CapabilityBoundingSet = "CAP_NET_BIND_SERVICE CAP_NET_ADMIN";
      ProtectSystem = "strict";
      ReadWritePaths = [ config.services.caddy.logDir ];
      ProtectControlGroups = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
```

i think the biggest problem (before) is the syscall filter
