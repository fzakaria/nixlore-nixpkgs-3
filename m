From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: add SSL_CERT_FILE environment variable
Date: Wed, 26 Apr 2017 22:39:03 +0000
Message-ID: <25251.c297561593@nixpkgs.nixlore.dev>
In-Reply-To: <25251@nixpkgs.nixlore.dev>
References: <25251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25251#issuecomment-297561593
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the idea is that `NIX_SSL_CERT_FILE` _should_ work, and if it
doesn't we probably should make it. Probably not something for this PR but
I'd leave a comment in the code that it's weird
On Wed, Apr 26, 2017 at 18:37 Renzo Carbonara <notifications@github.com>
wrote:

> *@k0001* commented on this pull request.
> ------------------------------
>
> In pkgs/build-support/fetchdarcs/default.nix
> <https://github.com/NixOS/nixpkgs/pull/25251#discussion_r113579237>:
>
> >
>  if md5 != "" then
>    throw "fetchdarcs does not support md5 anymore, please use sha256"
>  else
>  stdenv.mkDerivation {
>    name = "fetchdarcs";
> +  SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
>
> SSL_CERT_FILE works. I can change this to NIX_SSL_CERT_FILE if that's the
> recommendation and works all the same.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25251#discussion_r113579237>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKPw_V1n6lpgDqJAxDdOoiJX4ApyFZks5rz8cTgaJpZM4NJYg6>
> .
>
