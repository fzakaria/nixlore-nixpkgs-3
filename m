From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Fri, 14 Dec 2018 11:34:06 +0000
Message-ID: <43233.rc241725988@nixpkgs.nixlore.dev>
In-Reply-To: <43233.patch.317ece1f2233@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.patch.317ece1f2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r241725988
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/verify-signature.sh b/pkgs/build-support/setup-hooks/verify-signature.sh
> @@ -0,0 +1,45 @@
> [...]
> +
> +# verifySignature SIGFILE DATAFILE UNCOMPRESS
> +# verify the signature SIGFILE for the file DATAFILE
> +# if DATAFILE is omitted, it is derived from SIGFILE by dropping the .asc or .sig suffix
> +# if UNCOMPRESS is set, uncompress DATAFILE before verification
> +verifySignature() {
> +  if [ -z "$3" ]; then
> +    gpgv --keyring pubring.kbx "$1" "$2" || exit 1

Can you make gpg ignoring expire dates? Otherwise it will become a problem when somebody tries to build an old nixpkgs revision. We could print a warning if a gpg key is expired.
