From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Wed, 11 Jan 2017 18:32:38 +0000
Message-ID: <20859.c271953979@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-271953979
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, yes it is, a more secure polkit configuration is the following, which must be specified in the configuration.nix. It it possible to add this to the package configuration or at least to the documentation  somewhere, so the users installing gopenvpn will know about this and not rely on installing **gopenvpn** alone.

```
    polkit = {
      enable = true;
      extraConfig = ''
        polkit.addRule(function(action, subject) {
          if(action.lookup("program").endsWith('/bin/openvpn')) {
            return polkit.Result.YES;
          }
        });
      '';
    };
```
