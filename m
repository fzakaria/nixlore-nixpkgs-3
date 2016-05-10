From: "blueberry" <blueberry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission service broke after 15.09 -> 16.03 upgrade
Date: Tue, 10 May 2016 15:55:14 +0000
Message-ID: <15361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15361
X-GitHub-Login: blueberry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I had a working transmission service configured in 15.09. I upgraded to 16.03. The service is there, but does not work properly. The settings are practically the defaults:

``` nix
services.transmission = {
    enable = true;
    settings = { rpc-whitelist = "127.0.0.1,192.168.*.*"; };
  };
```

The service is active, but I cannot connect to it neither with web interface, nor with transmission-qt (both worked previously).

systemctl status shows line such as this for all torrents that I already had in the download queue:
`May 10 17:41:25 g190 transmission-daemon[885]: [2016-05-10 17:41:25.466] Kolor biblioteka (6 - 11) Scrape error: Could not connect to tracker (announcer.c:1279)`

@bjornfor @unaizalakain @hrdinka  @wizeman So, obviously something changed in the way transmission should be configured in the meantime, but I couldn't find any documentation. Can anyone help, or at least share theirs configuration that works?
### Steps to reproduce

Upgrade from NixOS 15.09 -> 16.03
## Technical details
- System: NixOS: `16.03`
- Nix version: `1.11.2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15361
