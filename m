From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Fri, 01 Jan 2027 15:35:51 +0000
Message-ID: <604374.rc5117344341@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.0ac35f1d2a19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r5117344341
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101153551.8q5XP-lx1KXQL_vdA2BozsSshtmuwykVDpl_TJlO_0A@z>

> diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
> @@ -25,6 +25,10 @@
>        wait_for_prowlarr()
>        prowlarr_api("tag", """--json '{"label": "migrated"}'""")
>  
> +    with subtest("Prowlarr leaves updates to Nix"):
> +      status = json.loads(prowlarr_api("system/status"))
> +      assert status["packageUpdateMechanism"] == "external", status

```suggestion
      t.assertEqual(status["packageUpdateMechanism"], "external")
```
