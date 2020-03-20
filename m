From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: add support for netdata
Date: Fri, 20 Mar 2020 11:48:09 +0000
Message-ID: <82985.rc395585392@nixpkgs.nixlore.dev>
In-Reply-To: <82985.rc395533281@nixpkgs.nixlore.dev>
References: <82985@nixpkgs.nixlore.dev> <82985.rc395533281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82985#discussion_r395585392
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
>    };
>  
> +  patches = [
> +    # Add support for netdata
> +    # https://github.com/koct9i/ioping/pull/41
> +    ./ioping-netdata.patch

The following works:

```
$ ioping --json /dev/nvme0n1p1 | jq -r --stream "fromstream(1|truncate_stream(inputs)) | \"BEGIN 'ioping.\(.target.path)_\(.io.size)_\(.io.operation)_latency' \(.io.time)\n\""
BEGIN 'ioping./dev/nvme0n1p1_4096_read_latency' 29674022
BEGIN 'ioping./dev/nvme0n1p1_4096_read_latency' 30263366
BEGIN 'ioping./dev/nvme0n1p1_4096_read_latency' 248194
BEGIN 'ioping./dev/nvme0n1p1_4096_read_latency' 30365810
BEGIN 'ioping./dev/nvme0n1p1_4096_read_latency' 1116499
```
