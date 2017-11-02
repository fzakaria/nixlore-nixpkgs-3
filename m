From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Thu, 02 Nov 2017 14:08:25 +0000
Message-ID: <20859.c341432255@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-341432255
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can we use the following polkit configuration. Note that this isn't tested as I don't have time at this instant.

```
    # polkit
    polkit = {
      enable = true;
      extraConfig = ''
        polkit.addRule(function(action, subject) {
          if(action.lookup("program") == ${pkgs.openvpn}/bin/openvpn) {
            return polkit.Result.YES;
          }
        });
      '';
    };
```

Currently the polkit configuration needs to be added to the configuration.nix separately. Is there a way to add it automatically when installing gopenvpn.
