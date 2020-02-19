From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consul service doesn't start in nix-container on boot
Date: Wed, 19 Feb 2020 16:32:29 +0000
Message-ID: <80475.c588312594@nixpkgs.nixlore.dev>
In-Reply-To: <80475@nixpkgs.nixlore.dev>
References: <80475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80475#issuecomment-588312594
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this helps: 
```
    systemd.services.consul = {
        requires        = [ "network-online.target" ];
    };
```

I'll create a PR later.
