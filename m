From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: QGIS problem with ~/.qgis2/qgis.db permissions
Date: Wed, 14 Mar 2018 23:56:38 +0000
Message-ID: <37042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37042
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upon installing qgis, and launching it on 17.09, and then shutting it down and relaunching, it gives an error saying:

```
Update of view in private qgis.db failed. table vw_srs already exists
```

The problem is that `~/.qgis2/qgis.db` has been given the wrong permissions. That is `r--r--r--` for some reason. The solution is to `chmod u+w ~/.qgis2/qg,is.db`.

This problem has been reported on QGIS issues before and they are just saying that the permissions need to be changed.

But I'm not sure if this is a problem in how qgis is packaged in nixos, or a problem within qgis.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37042
