From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: init at 6.6.7
Date: Fri, 22 Feb 2019 10:44:18 +0000
Message-ID: <56160.rc259292887@nixpkgs.nixlore.dev>
In-Reply-To: <56160.rc259076079@nixpkgs.nixlore.dev>
References: <56160@nixpkgs.nixlore.dev> <56160.rc259076079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56160#discussion_r259292887
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcptrace/default.nix b/pkgs/tools/networking/tcptrace/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.tcptrace.org/download/${name}-${version}.tar.gz";
> +    sha256 = "1g8hd6sqwf1f41am5m30kyy0i4wmdzy9ssj7g64s0g4ka500lf33";
> +  };
> +  patches = [
> +    ./debian545595-tcpdump-private-functions.patch
> +    ./debian624296-url-decoding.patch
> +    ./debian829714-reproducible-builds.patch

Where should I fetchpatch them from?  AFAICT they only live in a source tarball on a Debian mirror.  One of them is mine, written just for this derivation.

Quoth fetchpatch:
```sh
# This is primarily useful for dynamically generated patches,
# such as GitHub's or cgit's, where the non-significant content parts
# often change with updating of git or cgit.
```
