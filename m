From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 25 Mar 2020 21:03:52 +0000
Message-ID: <82353.rc398167956@nixpkgs.nixlore.dev>
In-Reply-To: <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r398167956
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
> @@ -1,24 +1,37 @@
> [...]
> -  '';
> +    meta = with stdenv.lib; {
> +      description = "Sharing solution for files, calendars, contacts and more";
> +      homepage = https://nextcloud.com;
> +      maintainers = with maintainers; [ schneefux bachp globin fpletz ma27 ];
> +      license = licenses.agpl3Plus;
> +      platforms = with platforms; unix;
> +      knownVulnerabilities = optional insecure "Nextcloud version ${version} is EOL!";

```suggestion
      knownVulnerabilities = optional insecure "Nextcloud version ${version} is EOL";
```

We don't have to shout :smile:
