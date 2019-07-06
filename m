From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbfs: 2.11.0 -> 4.1.0
Date: Sat, 06 Jul 2019 16:49:02 +0000
Message-ID: <64377.rc300836636@nixpkgs.nixlore.dev>
In-Reply-To: <64377.patch.d8bbbeb38a6d@nixpkgs.nixlore.dev>
References: <64377@nixpkgs.nixlore.dev> <64377.patch.d8bbbeb38a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64377#discussion_r300836636
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/kbfs.nix b/pkgs/tools/security/keybase/kbfs.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = keybase.version;
> +
> +  goPackagePath = "github.com/keybase/client";
> +  subPackages = [ "go/kbfs/kbfsfuse" "go/kbfs/kbfsgit/git-remote-keybase" ];
> +
> +  dontRenameImports = true;
> +
> +  src = keybase.src;

```suggestion
  inherit (keybase) src version;
```

And also remove version assignment above.
