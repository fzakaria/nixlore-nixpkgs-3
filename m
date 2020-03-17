From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fail2ban: Make default settings optional/changable
Date: Tue, 17 Mar 2020 19:03:50 +0000
Message-ID: <62734.c600245533@nixpkgs.nixlore.dev>
In-Reply-To: <62734@nixpkgs.nixlore.dev>
References: <62734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62734#issuecomment-600245533
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 service fail2ban updated - #67931
Example worked variant:
```
   ignoreIP = [ "192.168.0.0/16" ];
    jails = {
      sshd = ''
        maxretry = 2
        mode     = aggressive
      '';
    };
```
