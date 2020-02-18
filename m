From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: Added additional dependency boto3, needed for s3 cache support
Date: Tue, 18 Feb 2020 07:19:10 +0000
Message-ID: <80410.rc380493846@nixpkgs.nixlore.dev>
In-Reply-To: <80410.patch.fb43250010e9@nixpkgs.nixlore.dev>
References: <80410@nixpkgs.nixlore.dev> <80410.patch.fb43250010e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80410#discussion_r380493846
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -38,6 +38,7 @@ buildPythonApplication rec {
>      substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
>    '';
>    propagatedBuildInputs = [
> +    boto3

do you mind adding a note as to why this is necessary?
```suggestion
    boto3 # needed for caches service
```
