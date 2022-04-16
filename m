From: "keithy" <keithy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declare Syncthing GUI password option
Date: Sat, 16 Apr 2022 17:52:15 +0000
Message-ID: <85336.c1100720091@nixpkgs.nixlore.dev>
In-Reply-To: <85336@nixpkgs.nixlore.dev>
References: <85336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85336#issuecomment-1100720091
X-GitHub-Login: keithy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like this?

```
{ config, lib, ... }:

lib.mkIf config.services.syncthing.enable 

{
  services.syncthing.extraOptions.gui = {
        user = "keith";
        password = "....";
      };
}
```

Unfortunately it seems to take a plaintext password, unlike the syncthing docs indicate.
