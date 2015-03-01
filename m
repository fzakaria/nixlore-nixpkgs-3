From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Slurm module
Date: Sun, 01 Mar 2015 22:32:58 +0000
Message-ID: <6611.c76635380@nixpkgs.nixlore.dev>
In-Reply-To: <6611@nixpkgs.nixlore.dev>
References: <6611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6611#issuecomment-76635380
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added basic fields for configuring the service. Thx @manpages

Simple config can now be like that

``` nix
  services = {
    munge.enable = true;
    slurm = {
      server.enable = true;
      client.enable = true;
      controlMachine = "foo";
      nodeName = "nixos CPUs=8 State=UNKNOWN";
      partitionName = "test Nodes=nixos Default=YES MaxTime=INFINITE State=UP";
    };
  };

```
