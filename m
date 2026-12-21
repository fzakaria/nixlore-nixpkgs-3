From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: modernize
Date: Mon, 21 Dec 2026 08:22:42 +0000
Message-ID: <605373.rc4998584721@nixpkgs.nixlore.dev>
In-Reply-To: <605373.patch.724926d0400a@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev> <605373.patch.724926d0400a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373#discussion_r4998584721
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221082242.WYCBFqVKe2V5fk9TVTATYVM47frJjO6w9g3dULDjipk@z>

> diff --git a/pkgs/by-name/sb/sbt-extras/package.nix b/pkgs/by-name/sb/sbt-extras/package.nix
> @@ -16,16 +16,16 @@
> [...]
>    version = "2026-05-04";
>  
>    src = fetchFromGitHub {
>      owner = "dwijnand";
>      repo = "sbt-extras";
> -    inherit rev;
> -    sha256 = "yJZ509OU7bZzG22BxEt3bs71Vlhz+9oOi13RWVhqE2M=";
> +    rev = finalAttrs.rev;

Idiomatically, this would normally be

```suggestion
    inherit (finalAttrs) rev;
```
