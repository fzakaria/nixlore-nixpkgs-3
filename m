From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: apply allocator settings to systemd units
Date: Fri, 31 May 2019 04:53:53 +0000
Message-ID: <62238.c497574882@nixpkgs.nixlore.dev>
In-Reply-To: <62238@nixpkgs.nixlore.dev>
References: <62238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62238#issuecomment-497574882
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this method:
```
  environment.etc."ld-nix.so.preload".text = ''
    ${pkgs.jemalloc}/lib/libjemalloc.so
  '';
```
and
```
  systemd.services.mysql = with pkgs; {
    environment = {
      LD_PRELOAD = "${pkgs.jemalloc450}/lib/libjemalloc.so";
    };
  ...
```
before this PR #60187
