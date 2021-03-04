From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/drone-server: init
Date: Thu, 04 Mar 2021 08:21:39 +0000
Message-ID: <73971.c790421418@nixpkgs.nixlore.dev>
In-Reply-To: <73971@nixpkgs.nixlore.dev>
References: <73971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73971#issuecomment-790421418
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause for the error above. I had to add a few packages to get it to resolve DNS
```nix
   path = [
      pkgs.git
      pkgs.gnutar
      pkgs.bash
      pkgs.nixUnstable
      pkgs.gzip
      pkgs.bind
      pkgs.dnsutils
      pkgs.openssh
    ];
  ```

Drone doesn't seem to be able to run nix commands though:
```nix
+ nix shell 'nixpkgs#hello' -c hello
error: --- Error --- nix
cannot open connection to remote store 'daemon': error: --- SysError --- nix
reading from file: Connection reset by peer
```
