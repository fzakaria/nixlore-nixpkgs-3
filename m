From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Tue, 31 May 2016 12:55:49 +0000
Message-ID: <15815.c222679754@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815#issuecomment-222679754
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `default.target` is not the correct one, but `multi-user.target`. Here is how I've fixed firewall:

```
         systemd.services.firewall = lib.mkIf config.networking.firewall.enable {
           wantedBy = [ "multi-user.target" ];
         };
```

I think, I should review my PR once more and better understand the difference between `default` and `multi-user`.
