From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Supercollider fails to build in unstable
Date: Wed, 29 Jul 2015 18:28:05 +0000
Message-ID: <9048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9048
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after updating to commit 9d5508d85c33b8fb22d79dde6176792eac2c2696 in the unstable channel, supercollider fails to build. The only possibly relevant customization in my configuration.nix is that I have jack support enabled in pulseaudio, with

```
  hardware = {
    pulseaudio = {
      enable = true;
      package = pkgs.pulseaudioLight.override { jackaudioSupport = true; };
    };
  };
```

the build error is something to do with libsupernova and the c++ stl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9048
