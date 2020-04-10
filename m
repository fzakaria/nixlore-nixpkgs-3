From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.2.2 -> 3.5.0
Date: Fri, 10 Apr 2020 16:30:49 +0000
Message-ID: <84880.rc406835605@nixpkgs.nixlore.dev>
In-Reply-To: <84880.patch.2a9866fc2c4d@nixpkgs.nixlore.dev>
References: <84880@nixpkgs.nixlore.dev> <84880.patch.2a9866fc2c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84880#discussion_r406835605
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fcppt/default.nix b/pkgs/development/libraries/fcppt/default.nix
> @@ -1,20 +1,39 @@
> [...]
> +      rev = "v${version}";
> +      sha256 = "07n1aqyaixbd66l24km5ip3pkmidkx9m3saygf7cfp6vvbgmi42l";
> +    };
> +
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [];
> +
> +    cmakeFlags = [];

```suggestion
```
Same for `buildInputs`; if you don't have any, let's just omit it.
