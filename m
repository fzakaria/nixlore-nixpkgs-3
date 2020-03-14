From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octoprint: 1.3.12 -> 1.4.0, use python3
Date: Sat, 14 Mar 2020 10:31:33 +0000
Message-ID: <82392.c599038179@nixpkgs.nixlore.dev>
In-Reply-To: <82392@nixpkgs.nixlore.dev>
References: <82392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82392#issuecomment-599038179
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an error when running `nixos-rebuild`:
```
error: undefined variable 'buildPlugin' at /home/gebner/nixpkgs/pkgs/applications/misc/octoprint/plugins.nix:170:21
```

My octoprint configuration is as follows:
```nix
  services.octoprint = {
    enable = true;
    plugins = ps: with ps; [ printtimegenius touchui psucontrol ];
  };
```
