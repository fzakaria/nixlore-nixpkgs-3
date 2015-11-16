From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pipelight: Add support for 32 bit linux via #9000
Date: Mon, 16 Nov 2015 14:24:31 +0000
Message-ID: <11060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11060
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an update to #9000 (sorry for the extra PR, I don't know if there's a cleaner way to suggest changes via github). I've removed some inputs which don't seem to be used, passed in stdenv_32bit via all-packages.nix and tried to test it a bit. It seems to do something (a window pops up when I start firefox after enabling e.g. widevine). But examples I found didn't seem to work:
- http://www.iis.net/media/experiencesmoothstreaming1080p
- http://pipelight.net/cms/plugin-widevine.html

The patch also seems to be outdated e.g. 

```
$ pipelight-plugin --system-check
/home/goibhniu/.nix-profile/bin/pipelight-plugin: line 424: /usr/bin/id: No such file or directory
```

any ideas @jraygauthier, @nathanielbaxter?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11060
base-commit: 0ceda119d7f125e879358116c05d291780797ef7
