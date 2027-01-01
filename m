From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Fri, 01 Jan 2027 15:36:16 +0000
Message-ID: <604374.rc5117346153@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.50dead8958b5@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.50dead8958b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r5117346153
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101153616.xgnjMa6rDeNTs_nj3hZLs5AAC_up-2DBLqpRAzt8s1k@z>

> diff --git a/nixos/tests/radarr.nix b/nixos/tests/radarr.nix
> @@ -7,12 +7,23 @@
> [...]
> +
> +      machine.wait_for_unit("radarr.service")
> +      machine.wait_for_open_port(7878)
> +      machine.succeed("curl --fail http://localhost:7878/")
> +
> +      with subtest("Radarr leaves updates to Nix"):
> +        status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${nodes.machine.services.radarr.settings.auth.apikey}' http://localhost:7878/api/v3/system/status"))
> +        assert status["packageUpdateMechanism"] == "external", status

```suggestion
        t.assertEqual(status["packageUpdateMechanism"], "external")
```
