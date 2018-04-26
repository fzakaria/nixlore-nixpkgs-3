From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.0.7 -> 1.1.0, according changes
Date: Thu, 26 Apr 2018 21:48:59 +0000
Message-ID: <39512.c384799703@nixpkgs.nixlore.dev>
In-Reply-To: <39512@nixpkgs.nixlore.dev>
References: <39512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39512#issuecomment-384799703
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium on Hydra fails the checks:
```
evaluation aborted with the following error message: 'Package ‘chromium-66.0.3359.117’ in /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci/pkgs/applications/networking/browsers/chromium/browser.nix:48 has an invalid meta attrset:
	 - key 'timeout' is unrecognized; expected one of: 
	      ['available', 'badPlatforms', 'branch', 'broken', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'updateWalker', 'version'], refusing to evaluate.
```

Related to [Slow chromium build is blocking channels #39476](https://github.com/NixOS/nixpkgs/issues/39476)
