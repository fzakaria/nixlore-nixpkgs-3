From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] losslesscut: fix and enhance unstable version updating and fix the unstable version date
Date: Thu, 17 Dec 2026 18:42:54 +0000
Message-ID: <602117.rc4967313430@nixpkgs.nixlore.dev>
In-Reply-To: <602117.patch.1a6f1058b545@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev> <602117.patch.1a6f1058b545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117#discussion_r4967313430
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
> @@ -1,23 +1,213 @@
> [...]
> -    exit 0
> +packageFilePath=$ROOT/package.nix
> +tagPrefix="v"
> +tagVersionCode="tag = \"$tagPrefix\${finalAttrs.version}\";"
> +newVersion=
> +if [[ -n "$_arg_version" ]]; then
> +  newVersion=$_arg_version
> +  echo "nevVersion is specified as $newVersion" >&2

minor spelling mistake

```suggestion
  echo "newVersion is specified as $newVersion" >&2
```
