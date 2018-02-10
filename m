From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add autoStart option for Kafka and Zookeeper services
Date: Sat, 10 Feb 2018 11:18:40 +0000
Message-ID: <34613.c364644615@nixpkgs.nixlore.dev>
In-Reply-To: <34613@nixpkgs.nixlore.dev>
References: <34613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34613#issuecomment-364644615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor in adding an `autoStart` option to every possible service, we have in NixOS.
Currently it is possible to disable auto start by using:

```nix
systemd.targets.openssh.wantedBy = lib.mkOverride 50 [];
```

I would propose to either document this method or provide a more general option that works for every system (global option or function).
