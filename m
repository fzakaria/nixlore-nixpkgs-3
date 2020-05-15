From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifmetric: init at 0.3
Date: Fri, 15 May 2020 04:43:10 +0000
Message-ID: <79186.rc425562909@nixpkgs.nixlore.dev>
In-Reply-To: <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
References: <79186@nixpkgs.nixlore.dev> <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79186#discussion_r425562909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ifmetric/default.nix b/pkgs/os-specific/linux/ifmetric/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://0pointer.de/lennart/projects/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "1v0s5x81jzwnnl7hr254d4nkyc8qcv983pzr6vqmbr9l9q553a0g";
> +  };
> +
> +  patches = [
> +    (fetchurl {

please add a comment about what this patch is for, and when to remove it (if relevant)
```suggestion
  patches = [
     # does X, Y, Z. Can be removed (next patch | never)
    (fetchurl {
```
