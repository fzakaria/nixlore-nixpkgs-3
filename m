From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 19:13:08 +0000
Message-ID: <82711.c602257487@nixpkgs.nixlore.dev>
In-Reply-To: <82711@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#issuecomment-602257487
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found my error. Conflicted wit this configuration:
```
  systemd.services.mysql = with pkgs; {
    environment = {
      LD_PRELOAD = "${pkgs.jemalloc450}/lib/libjemalloc.so";
    };
```
