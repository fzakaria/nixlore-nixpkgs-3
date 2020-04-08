From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Wed, 08 Apr 2020 17:58:57 +0000
Message-ID: <74716.rc405710595@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#discussion_r405710595
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scramp/default.nix b/pkgs/development/python-modules/scramp/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  disabled = pythonOlder "3.5";
> +
> +  # PyPI tarball doesn't contain the tests so let's use GitHub instead.
> +  src = fetchFromGitHub {
> +    owner = "tlocke";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0r1db2hnba9lsvj8b4xjvy36r50915x9g9id1i1nm4y74nhk98mw";

```suggestion
    sha256 = "07z0wlh5c4g1xpzjb46kj0qrz2abbrricy3rpl1yzmdd8n5wxrjk";
```
```
hash mismatch in fixed-output derivation '/nix/store/85w7l17whimq11crfqhib6v2rqxdi4vi-source':
  wanted: sha256:0r1db2hnba9lsvj8b4xjvy36r50915x9g9id1i1nm4y74nhk98mw
  got:    sha256:07z0wlh5c4g1xpzjb46kj0qrz2abbrricy3rpl1yzmdd8n5wxrjk
```
