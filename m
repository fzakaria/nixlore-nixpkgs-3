From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 04:18:55 +0000
Message-ID: <73906.rc403821739@nixpkgs.nixlore.dev>
In-Reply-To: <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev> <73906.patch.b0f0003c6e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#discussion_r403821739
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/services/elementary-notifications/default.nix b/pkgs/desktops/pantheon/services/elementary-notifications/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    rev = "db552b0c3466ba1099c7737c353b7225ab1896cc";
> +    sha256 = "1fhf4zx73qka935x5afv6zqsm2l37d1mjbhrbzzzz44dqwa2vp16";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkgconfig

In new derivations we should use

```suggestion
    pkg-config
```
