From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesos: services definitions
Date: Wed, 27 Aug 2014 15:52:27 +0000
Message-ID: <3802.c53595258@nixpkgs.nixlore.dev>
In-Reply-To: <3802@nixpkgs.nixlore.dev>
References: <3802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3802#issuecomment-53595258
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using following configuration:

```
services.zookeeper.enable = true;

  environment.systemPackages = with pkgs; [
    zookeeper
    spark
  ];

  services.mesos = {
    slave = {
      enable = true;
      master = "zk://localhost:2181/mesos";
    };
    master = {
      enable = true;
      zk = "zk://localhost:2181/mesos";
    };
  }; 
```

Can you show a bit more from the stack trace?
