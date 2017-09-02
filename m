From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Sat, 02 Sep 2017 07:58:26 +0000
Message-ID: <28428.rc136691515@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136691515
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +          sha256 = "0avqkn6362v7k2kg3afb35g4sfdvixjgy890clip4q174p9whhz0";
> +        };
> +      });
> +
> +      docker = super.docker.overridePythonAttrs (oldAttrs: rec {
> +          pname = "docker-py";
> +          version = "1.7.2";
> +          name = "${pname}-${version}";

This line is necessary for all the overrides since otherwise the old names will still be used.

Hopefully, after the release of 17.09, we can go further and get rid of `name` for `buildPython*` :)
