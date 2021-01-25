From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: init at 5.30
Date: Mon, 25 Jan 2021 10:22:57 +0000
Message-ID: <17048.c766712872@nixpkgs.nixlore.dev>
In-Reply-To: <17048@nixpkgs.nixlore.dev>
References: <17048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17048#issuecomment-766712872
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The web interface provides me with the list of Gutenprint PPDs when I select "Canon" as the model, but it doesn't show me the PPDs

according to https://nixos.wiki/wiki/Printing

```nix
# /etc/nixos/configuration.nix
{
  services.printing.enable = true;
  services.printing.drivers = [
    pkgs.gutenprint
    pkgs.gutenprintBin
    pkgs.cnijfilter2
  ];
}
```
