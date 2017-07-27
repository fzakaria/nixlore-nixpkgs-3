From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container interface is not removed when declarative container is removed.
Date: Thu, 27 Jul 2017 08:43:50 +0000
Message-ID: <16330.c318298877@nixpkgs.nixlore.dev>
In-Reply-To: <16330@nixpkgs.nixlore.dev>
References: <16330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16330#issuecomment-318298877
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. Here is minimal example:
```
  containers.test-eth = {
    privateNetwork = true;
    hostAddress = "10.231.136.1";
    localAddress = "10.231.136.2";
    autoStart = true;
    config = {};
  };
```
Rebuild, then rename container to `test-eth2`, and rebuild again. Observe:
```
$ nixos-container list                                                                                                                                    
test-eth2

$ ifconfig | grep ve-                                                                                                                                     
ve-test-eth: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500                                                                                                                                               
ve-test-eth2: flags=4163<UP,BROADCAST,RUNNING,MULTICAST>  mtu 1500
```
I'm on https://github.com/NixOS/nixpkgs/commit/1e1472ed93e1256dfdac4908ae8edcb90ceff21c
