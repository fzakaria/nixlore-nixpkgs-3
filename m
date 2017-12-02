From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Sat, 02 Dec 2017 04:54:26 +0000
Message-ID: <32212.c348668423@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#issuecomment-348668423
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Here's what I'm wondering: would it be better to have

```
networking.nat.forwardPorts = [
  { sourcePort = 22; proto = "tcp"; destination = "192.168.1.2:22"; }
  { sourcePort = { from = 8999; to = 9003; }; proto = "tcp"; destination = "192.168.1.2:8999-9003"; }
];
```

or

```
networking.nat.forwardPorts = [
  { sourcePort = 22; proto = "tcp"; destination = "192.168.1.2:22"; }
];
networking.nat.forwardPortRanges = [
  { sourcePortRange = { from = 8999; to = 9003; }; proto = "tcp"; destination = "192.168.1.2:8999-9003"; }
];
```
