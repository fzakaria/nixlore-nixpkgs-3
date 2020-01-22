From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Bring back ceph-volume
Date: Wed, 22 Jan 2020 08:51:39 +0000
Message-ID: <78243.rc369432369@nixpkgs.nixlore.dev>
In-Reply-To: <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
References: <78243@nixpkgs.nixlore.dev> <78243.patch.585ac580df58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78243#discussion_r369432369
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -91,6 +91,7 @@ let
>      ps.six
>      ps.pyyaml
>    ]);
> +  pyVersion = ceph-python-env.python.pythonVersion;

```suggestion
  sitePackages = ceph-python-env.python.sitePackages;
```
