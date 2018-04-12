From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mopidy-mpris
Date: Thu, 12 Apr 2018 12:19:32 +0000
Message-ID: <38842.rc181060105@nixpkgs.nixlore.dev>
In-Reply-To: <38842.patch.542d433bee13@nixpkgs.nixlore.dev>
References: <38842@nixpkgs.nixlore.dev> <38842.patch.542d433bee13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38842#discussion_r181060105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy-mpris/default.nix b/pkgs/applications/audio/mopidy-mpris/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "mopidy-mpris";
> +    rev = "v${version}";
> +    sha256 = "0a8hd7vcvy2whmb9qamafx787rjnvnkz4z36ncnydi0dirbnc3d1";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [ mopidy ];
> +
> +  doCheck = false;

Please remove this and set
```
checkPhase = ''
  py.test
'';
```
