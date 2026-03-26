From: "AlexLJordan" <AlexLJordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Thu, 26 Mar 2026 10:04:18 +0000
Message-ID: <72580.c4133258241@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-4133258241
X-GitHub-Login: AlexLJordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really upsetting.
I tried all the workarounds in this thread. Nothing worked.

I'm unable to ssh into the container with connection refused, even though firewall in the container is disabled (for testing).
When using `nixos-container root-login`, the container is unable to get a connection _out_ at all. `ping 8.8.8.8` fails with 
```
From 192.168.100.11 icmp_seq=1 Destination Host Unreachable
```

I'm on `nftables` if that matters, but it's the superior, modern option right?
Although I'm unsure if `sudo nft add rule nat POSTROUTING oif enp1s0 masquerade` was the correct invocation for what the others here suggested. 

I'll be available to provide full config and execute commands for further troubleshooting soon.
