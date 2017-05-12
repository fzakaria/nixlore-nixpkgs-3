From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 06:32:28 +0000
Message-ID: <25706.c300995407@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-300995407
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, but that seems like a bit of a hack, what's wrong with injecting a

```
"dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
"resolv.conf".source = "/run/systemd/resolve/resolv.conf";
```

Both at line: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L227
