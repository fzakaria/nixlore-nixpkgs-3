From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Tue, 13 Nov 2018 04:25:51 +0000
Message-ID: <50257.rc232893896@nixpkgs.nixlore.dev>
In-Reply-To: <50257.patch.2167b4e1bf54@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev> <50257.patch.2167b4e1bf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#discussion_r232893896
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  core = fetchurl {
> +    url    = "https://github.com/xoseperez/espurna/releases/download/${coreVersion}/espurna-${coreVersion}-espurna-core-${coreSize}.bin";
> +    sha256 = coreSha256;
> +  };
> +
> +in buildPythonApplication rec {
> +  name = "sonota-${version}";
> +  version = "20181007";

Just figured out recently that it is documented that when `version` is just a git rev it should be
```
unstable-YYYY-MM-DD
```

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
