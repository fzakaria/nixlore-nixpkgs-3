From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Sat, 14 Jan 2017 11:20:40 +0000
Message-ID: <21875.c272617978@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-272617978
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think at least the `device` option is not obvious on first spot.  Also this might duplicate nixos options documentation, having a copy and paste example would save people a lot of time when installing nixos on a new device. I would also use link-local addresses in the example as this is the main motivation for the device option in the first place.

```
networking.defaultGateway6 = {
   address = "fe80::1";
   device = "enp3s0";
};
```
