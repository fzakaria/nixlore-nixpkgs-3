From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Wed, 09 Oct 2019 22:26:41 +0000
Message-ID: <69360.c540231628@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-540231628
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also could you run the output of:

```

echo "Slaves = $(cat /sys/class/net/bond0/bonding/slaves)"
echo "Primary = $(cat /sys/class/net/bond0/bonding/primary)"
echo "Active Slave = $(cat /sys/class/net/bond0/bonding/active_slave)"
```

I'll get some packet boxes through nixos to debug this.  so not too important that you answer this quickly. but what I do would like to know is on what instance types you're experiencing this issue. that will help me a lot.
