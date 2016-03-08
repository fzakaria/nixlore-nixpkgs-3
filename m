From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?15.09_=E2=86=92_16.03_update_breaks_syncthing_service_with_cust?= =?utf-8?q?om_dataDir?=
Date: Tue, 08 Mar 2016 20:08:38 +0000
Message-ID: <13768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13768
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When upgrading my system from 15.09 to 16.03-beta the `syncthing` service failed, it was working fine under 15.09 with the following configuration

```
  services.syncthing = {
    enable = true;
    dataDir = "/home/rycee";
    user = "rycee";
  };
```

Turns out that 44788bb2ce5ecb025b63c71226ab613a05a334d3 changed the way the `dataDir` attribute works and changing the configuration to

```
  services.syncthing = {
    enable = true;
    dataDir = "/home/rycee/.syncthing";
    user = "rycee";
  };
```

fixed the issue. I didn't find any mention of this backwards incompatible change in the corresponding [release log](https://nixos.org/releases/nixos/16.03-beta/nixos-16.03.30.2068621/manual/release-notes.html#sec-releasel/release-notes.html#sec-release-16.03-16.03). It would be nice with an entry for this in the release log.

CC: @garbas, @fazo96

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13768
