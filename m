From: "dgiridharan" <dgiridharan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Wed, 25 Dec 2024 01:13:37 +0000
Message-ID: <38161.c2561523577@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-2561523577
X-GitHub-Login: dgiridharan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing! Thanks for providing the NixOS module for Cockpit!

I wanted to access Cockpit from another machine (and not just localhost) within the network. As such I've the following configuration:

```
services.cockpit = {
  enable = true;
  port = 9090;
  openFirewall = true;
  settings = {
    WebService = {
      AllowUnencrypted = true;
    };
  };
};
```

Everything works well. That said, when I try accessing Cockpit from my laptop on the same network, I can't enable admin controls. It throws the following error:

![image](https://github.com/user-attachments/assets/7f70d477-a921-40a0-891c-35e1538a548b)

I'm really new to Nix so sorry if this is a basic problem!

I suspect this might be due to different paths on NixOS. Does anyone know if it’s possible to use [nix-ld](https://github.com/nix-community/nix-ld) to resolve this issue?

Would love to hear if anyone has managed to fix this. Thanks in advance!
