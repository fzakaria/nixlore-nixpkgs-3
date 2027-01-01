From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Fri, 01 Jan 2027 15:36:49 +0000
Message-ID: <604374.rc5117348298@nixpkgs.nixlore.dev>
In-Reply-To: <604374.patch.234d95bf42ab@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev> <604374.patch.234d95bf42ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#discussion_r5117348298
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101153649.s-z3MH51y4NslYI29mvfQiy1TFygM2HqmUxU-cNbBZk@z>

> diff --git a/nixos/tests/sonarr.nix b/nixos/tests/sonarr.nix
> @@ -7,12 +7,23 @@
> [...]
> +
> +      machine.wait_for_unit("sonarr.service")
> +      machine.wait_for_open_port(8989)
> +      machine.succeed("curl --fail http://localhost:8989/")
> +
> +      with subtest("Sonarr leaves updates to Nix"):
> +        status = json.loads(machine.succeed("curl --fail --header 'X-Api-Key: ${nodes.machine.services.sonarr.settings.auth.apikey}' http://localhost:8989/api/v3/system/status"))
> +        assert status["packageUpdateMechanism"] == "external", status

```suggestion
        t.assertEqual(status["packageUpdateMechanism"], "external")
```
