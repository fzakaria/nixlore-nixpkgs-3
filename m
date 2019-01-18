From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.jq: init at 0.1.6
Date: Fri, 18 Jan 2019 01:53:19 +0000
Message-ID: <54014.rc248904930@nixpkgs.nixlore.dev>
In-Reply-To: <54014.patch.30ba3a17d23c@nixpkgs.nixlore.dev>
References: <54014@nixpkgs.nixlore.dev> <54014.patch.30ba3a17d23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54014#discussion_r248904930
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jq/default.nix b/pkgs/development/python-modules/jq/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "jq";
> +  version = "0.1.6";
> +
> +  srcs = fetchPypi {
> +    inherit pname version;
> +    sha256 = "34bdf9f9e49e522e1790afc03f3584c6b57329215ea0567fb2157867d6d6f602";
> +  };
> +  patches = [./jq-py-setup.patch];

**Nitpick warning**

```suggestion
  patches = [ ./jq-py-setup.patch ];
```

And for the rest of the lists in here.
