From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.22.0-r1 -> 3.29.0-r1 + sqlite fix
Date: Tue, 22 Oct 2019 21:35:17 +0000
Message-ID: <71711.rc337761657@nixpkgs.nixlore.dev>
In-Reply-To: <71711.rc337714305@nixpkgs.nixlore.dev>
References: <71711@nixpkgs.nixlore.dev> <71711.rc337714305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71711#discussion_r337761657
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -1,21 +1,29 @@
> [...]
>  
>    buildInputs = [ sqlite ];
>  
> +  patches = [
> +    # Fixes a test failure with sqlite 3.30, see https://github.com/rogerbinns/apsw/issues/275
> +    (fetchpatch {
> +      url = "https://github.com/rogerbinns/apsw/commit/13df0b57bff59542978abf7c0a440c9274e3aac3.diff";
> +      sha256 = "17rlp9xv1xilvb830i3iwypzg52nfylw4b8xx97jzb1c2wcpxz8k";

that's why i always just change the last character, so that it's invalid and forces a cache miss :)
