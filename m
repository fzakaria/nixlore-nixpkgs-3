From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patch kdelibs for CVE-2019-14744
Date: Wed, 02 Oct 2019 21:35:32 +0000
Message-ID: <70264.rc330782621@nixpkgs.nixlore.dev>
In-Reply-To: <70264.patch.9a0674296ee6@nixpkgs.nixlore.dev>
References: <70264@nixpkgs.nixlore.dev> <70264.patch.9a0674296ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70264#discussion_r330782621
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pykde4/kdelibs.nix b/pkgs/development/python-modules/pykde4/kdelibs.nix
> @@ -12,6 +12,14 @@ stdenv.mkDerivation rec {
> [...]
>      sha256 = "1zn3yb09sd22bm54is0rn98amj0398zybl550dp406419sil7z9p";
>    };
> +  patches = [
> +    # https://phabricator.kde.org/D22989
> +    (fetchpatch {
> +      url = "https://cgit.kde.org/kdelibs.git/patch/?id=2c3762feddf7e66cf6b64d9058f625a715694a00";
> +      sha256 = "1wbzywh8lcc66n6y3pxs18h7cwkq6g216faz27san33jpl8ra1i9";
> +      name = "kdelibs-D22989.patch";

CVE-2019-14744.patch (see https://github.com/NixOS/nixpkgs/issues/70102#issuecomment-537679033)
