From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Sat, 19 Dec 2026 08:55:39 +0000
Message-ID: <604374.rc4987098014@nixpkgs.nixlore.dev>
In-Reply-To: <604374.rc4986396083@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.rc4986396083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r4987098014
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
> @@ -25,6 +25,10 @@
>        wait_for_prowlarr()
>        prowlarr_api("tag", """--json '{"label": "migrated"}'""")
>  
> +    with subtest("Prowlarr leaves updates to Nix"):
> +      status = json.loads(prowlarr_api("system/status"))
> +      assert status["packageUpdateMechanism"] == "external", status
> +

You're right. I added the test for Radarr and Sonarr too.
