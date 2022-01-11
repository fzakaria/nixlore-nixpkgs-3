From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create virtual ip
Date: Tue, 11 Jan 2022 02:58:50 +0000
Message-ID: <10909.c1009554439@nixpkgs.nixlore.dev>
In-Reply-To: <10909@nixpkgs.nixlore.dev>
References: <10909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10909#issuecomment-1009554439
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another solution which is to use macvlans, which is pretty close and exactly what I needed

(In my case this allows olsrd to run on it's own interface without having network manager interfere)

```nix
{
  networking = {
    macvlans.mesh0 = {
      interface = "eth0";
    };
    interfaces = {
      mesh0 = {
        ipv4 = {
          addresses = [
            {
              address = ''10.12.23.66'';
              prefixLength = 16;
            }
          ];
        };
      };
  };
}
```
