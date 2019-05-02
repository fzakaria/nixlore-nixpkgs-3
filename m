From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 02 May 2019 13:40:09 +0000
Message-ID: <60646.c488677315@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#issuecomment-488677315
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll do the writeup later. In the meantime, you can test this change using:

```nix
{
  services.nginx = {
    preStart = "";
    stateDir = "/var/lib/nginx";
    appendConfig = "pid /run/nginx/nginx.pid;";
  };

  systemd.services.nginx.serviceConfig = {
      # User and group
      User = "nginx";
      Group = "nginx";
      # Filesystem access
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
      PrivateDevices = true;
      ProtectKernelTunables = true;
      ProtectKernelModules = true;
      ProtectControlGroups = true;
      StateDirectory = "nginx";
      StateDirectoryMode = 750;
      RuntimeDirectory = "nginx";
      RuntimeDirectoryMode = 750;
      # Capabilities
      CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
      AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
      NoNewPrivileges = true;
      # Misc.
      LockPersonality = true;
      RestrictRealtime = true;
      PrivateMounts = true;
      MemoryDenyWriteExecute = true;
}
```

nginx will warn that the `user` directive doesn't work when not running as root, but apart from that everything works.
