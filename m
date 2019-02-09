From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: 0.86.4 -> 0.87.1
Date: Sat, 09 Feb 2019 11:45:05 +0000
Message-ID: <55383.c462037524@nixpkgs.nixlore.dev>
In-Reply-To: <55383@nixpkgs.nixlore.dev>
References: <55383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55383#issuecomment-462037524
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks zoneminder as camera/switch/sensor.zoneminder has moved under the zoneminder component:

```
error: attribute 'camera.zoneminder' missing, at /home/peter/src/active/nixpkgs_unstable/pkgs/servers/home-assistant/default.nix:82:28
```

So ```parse-requirements.py``` changes from ```camera.zoneminder``` to ```zoneminder.camera``` although it should be ```camera.zoneminder```.
