From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 4.2.0 -> 5.0.0
Date: Wed, 10 Jun 2020 08:16:32 +0000
Message-ID: <86291.c641824156@nixpkgs.nixlore.dev>
In-Reply-To: <86291@nixpkgs.nixlore.dev>
References: <86291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86291#issuecomment-641824156
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @JJJollyjim. When I commented, I haven't seen that yet. Sorry for the noise.

For the record, virtiofsd is working fine for me. I manually spawn it via this systemd unit:
```
  systemd.services.virtiofsd-siona = {
    wantedBy = [ "multi-user.target" ];
    before = [ "libvirtd.service" ];
    path = [ pkgs.qemu ];
    serviceConfig =
      { ExecStart = pkgs.writeScript "virtiofsd-loop" ''#!/bin/sh
            while true; do ${pkgs.qemu}/libexec/virtiofsd --socket-path=/var/lib/libvirt/siona-vhost-socket -o no_flock -o no_posix_lock -o source=/z/siona -o cache=always; done
'';         
        User = "root";
        Restart = "always";
      };
  };
```
