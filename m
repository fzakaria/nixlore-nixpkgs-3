From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add postgis 2.4.0
Date: Thu, 12 Oct 2017 11:03:15 +0000
Message-ID: <30321.rc144256538@nixpkgs.nixlore.dev>
In-Reply-To: <30321.patch.8dcaa5b31316@nixpkgs.nixlore.dev>
References: <30321@nixpkgs.nixlore.dev> <30321.patch.8dcaa5b31316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30321#discussion_r144256538
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -303,6 +303,7 @@ in rec {
>    #tests.panamax = hydraJob (import tests/panamax.nix { system = "x86_64-linux"; });
>    tests.peerflix = callTest tests/peerflix.nix {};
>    tests.postgresql = callSubTests tests/postgresql.nix {};
> +  tests.postgis = callTest tests/postgis.nix { system = "x86_64-linux"; };

Do you have any particular reason to restrict to "x86_64" ? Why not letting it open:

```
tests.postgis = callTest tests/postgis.nix {};
```
