From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 07:13:53 +0000
Message-ID: <82920.c602006512@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-602006512
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this on localhost and seems to work! I had a successful two people video conference.

Just one minor issue/question, but it could be related to running it under localhost: I cannot access the front page of Jitsi Meet. Whenever I go to my IP on LAN `https://192.168.1.123`, it just forwards me automatically to some room like `https://192.168.1.123/HappyElephantsDanceRemorsefully`. Is this on purpose, a bug or just my localhost setup issue?

This is how I configured:
```
services.jitsi-meet = {
  enable = true;
  hostname = "192.168.1.123";  # my IP on LAN
  videobridge.openFirewall = true;
};
networking.firewall = {
  enable = true;
  allowedTCPPorts = [ 80 443 ];
};
```

I was expecting a similar front page as in https://meet.jit.si/ or is that just some custom configuration of their site? I might actually prefer this automatic redirection to a new room, but just wondering how it's expected to behave.
