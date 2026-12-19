From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 05:28:17 +0000
Message-ID: <604374.rc4986396083@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.efa7430de0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4986396083
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219052817.bs6oM6WrdJZUeZ3SV_VqnFIWybseiWu04hxLTX6H33w@z>

> diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
> @@ -25,6 +25,10 @@
>        wait_for_prowlarr()
>        prowlarr_api("tag", """--json '{"label": "migrated"}'""")
>  
> +    with subtest("Prowlarr leaves updates to Nix"):
> +      status = json.loads(prowlarr_api("system/status"))
> +      assert status["packageUpdateMechanism"] == "external", status
> +

Why not add this test to radarr and sonarr too?
