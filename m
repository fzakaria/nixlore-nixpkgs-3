From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] string-machine: init at unstable-2020-01-20
Date: Sun, 19 Jan 2020 20:55:12 +0000
Message-ID: <74041.rc368321996@nixpkgs.nixlore.dev>
In-Reply-To: <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
References: <74041@nixpkgs.nixlore.dev> <74041.patch.2190500bb329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74041#discussion_r368321996
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/string-machine/default.nix b/pkgs/applications/audio/string-machine/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    patchShebangs ./dpf/utils/generate-ttl.sh
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig ];

use canonical name
```suggestion
  nativeBuildInputs = [ pkg-config ];
```
