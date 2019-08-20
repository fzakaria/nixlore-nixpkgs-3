From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:00:49 +0000
Message-ID: <65480.rc315800912@nixpkgs.nixlore.dev>
In-Reply-To: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315800912
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "0ijwpwlwwbfh9fdfbwz6dgi6hpmaav2jm56mzxm6as50iwnb59fx";
> +  };
> +
> +  buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
> +    ++ lib.optional enableKioPluginSupport kio
> +    ++ lib.optional enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]

This doesn't look right. `lib.optional` only  takes one argument and implicitly wraps it in a list, so

```
   lib.optional true attribute
```

is equivalent to

```
   lib.optionals true [attribute]
```

In my opinion you should just always use `lib.optionals` and `lib.optional` should never have been added, but :man_shrugging: 
In either case, `lib.optional` with a list as the second argument is most likely wrong.
