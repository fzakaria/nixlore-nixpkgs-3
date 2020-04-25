From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsswitch: Make databases more configurable
Date: Sat, 25 Apr 2020 19:57:45 +0000
Message-ID: <85998.c619432722@nixpkgs.nixlore.dev>
In-Reply-To: <85998@nixpkgs.nixlore.dev>
References: <85998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85998#issuecomment-619432722
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah example from my Samba DC config:
```nix
{
    system.nssDatabases = rec {
      passwd = [ "winbind" ];
      group = passwd;
    };
}
```

Results in

```
passwd:    files winbind mymachines systemd
group:     files winbind mymachines systemd
…
```
