From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Fri, 16 Feb 2024 02:47:06 +0000
Message-ID: <27535.c1947675347@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-1947675347
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I can tell, the best way to do that is
>
> ```shell
> sudo mkdir /run/systemd/system/nix-daemon.service.d/
> cat << EOF >/run/systemd/system/nix-daemon.service.d/override.conf  
> [Service]
> Environment="http_proxy=socks5h://localhost:7891"
> Environment="https_proxy=socks5h://localhost:7891"
> Environment="all_proxy=socks5h://localhost:7891"
> EOF
> sudo systemctl daemon-reload
> sudo systemctl restart nix-daemon
> ```
@contrun The corresponding declarative and non-volatile approach is to add the following Module to your NixOS configuration(But it may be a problem when your proxy server stops to work...):
```nix
{
  systemd.services.nix-daemon.environment = {
    # socks5h mean that the hostname is resolved by the SOCKS server
    https_proxy = "socks5h://localhost:7891";
    # https_proxy = "http://localhost:7890"; # or use http prctocol instead of socks5
  };
}
```
