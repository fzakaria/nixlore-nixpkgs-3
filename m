From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i2pd service fails to start
Date: Sun, 28 May 2017 12:35:37 +0000
Message-ID: <26177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26177
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
i2pd service fails to start


### Steps to reproduce
1. in configuration.nix:
    
    ```nix
    services.i2pd.enable = true;
    services.i2pd.port = 12345;
    ```
2. `nixos-rebuild switch`


## Technical details

* System: 17.09pre107928.65477dcd34 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre107928.65477dcd34"
* Sandboxing enabled: build-use-sandbox = true

error:
```
i2pd[2520]: /nix/store/ljcxsi7x7046lilv550nnjd8gmnn24vx-i2pd/bin/i2pd: line 5:  2521 Illegal instruction     /nix/store/a0gqkfyzz67lkl8w1d8wc5g59mrvlaf4-i2pd-2.13.0/bin/i2pd --conf=/nix/store/p3j7vwcxik72i3ri8zz3iv52i6pz4l57-i2pd.conf --tunconf=/nix/store/rydg2a8gkh5ll12qdma0dc50f5552p0q-i2pd-tunnels.conf
```

5th line from the `/nix/store/p3j7vwcxik72i3ri8zz3iv52i6pz4l57-i2pd.conf`:

```
netid = 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26177
