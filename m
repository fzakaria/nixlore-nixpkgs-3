From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 22:00:03 +0000
Message-ID: <581672.rc5103504007@nixpkgs.nixlore.dev>
In-Reply-To: <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.patch.f8c005a10756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5103504007
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230220003.UGwU-vr5b3WCaC82FBLUp_TlsXN7MTeDxqUENsB-1aQ@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,221 @@
> [...]
>  {
>    options = {
>      services.unpackerr = {
>        enable = mkEnableOption "Unpackerr";
>  
>        settings = mkOption {
> -        type = configFormat.type;
> +        type = submodule {

I usually recommend that we just lean in to the project's settings format and make these env vars instead of doing all the translation from our own versions of the strings to env vars. Then we can document "use the env vars from upstream's documentation". How do you feel about that? Is keeping the toml format but translating it to env vars critical?
