From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkd: disallow useDHCP
Date: Sun, 27 Dec 2020 23:37:46 +0000
Message-ID: <69302.c751529349@nixpkgs.nixlore.dev>
In-Reply-To: <69302@nixpkgs.nixlore.dev>
References: <69302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69302#issuecomment-751529349
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concretely for the networkd case:
```nix
{
    systemd.network.networks."99-en-dhcp" = {
      matchConfig.Name = "en*";
      networkConfig.DHCP = "yes";
    };
}
```

to get DHCP on all ethernet devices.
