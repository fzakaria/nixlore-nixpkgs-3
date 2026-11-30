From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] c-blosc2: 3.5.0 -> 3.9.2, python3Packages.blosc2: 4.14.1 -> 4.17.0
Date: Mon, 30 Nov 2026 21:00:59 +0000
Message-ID: <591727.rc4745432050@nixpkgs.nixlore.dev>
In-Reply-To: <591727.patch.ad378b7f680f@nixpkgs.nixlore.dev>
References: <591727@nixpkgs.nixlore.dev> <591727.patch.ad378b7f680f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591727#discussion_r4745432050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130210059.Eo2iZRYIE0O6VBJBwDjBuetqUFRU200Xb2N3ivvBFEE@z>

> diff --git a/pkgs/development/python-modules/blosc2/default.nix b/pkgs/development/python-modules/blosc2/default.nix
> @@ -81,7 +85,14 @@ buildPythonPackage rec {
>        owner = "Blosc";
>        repo = "minicc";
>        rev = tinyccRev;
> -      hash = "sha256-qLomeOAw0ipIJOo8/GtBEa1ZsjVtEDlb3/ph7uMcsZk=";
> +      hash = "sha256-177sul+ZYx5+RSi5uN+tRC4XgyPRDAmT2zWjqmnAxy0=";
> +    })
> +    (fetchFromGitHub {

All libraries except yyjson seem to be specific to blosc2. Can't we use the nixpkgs yyjson instead?
