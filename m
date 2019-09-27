From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peepdf: init at 0.4.2
Date: Fri, 27 Sep 2019 20:12:32 +0000
Message-ID: <69324.rc329233851@nixpkgs.nixlore.dev>
In-Reply-To: <69324.patch.0bd80daf4709@nixpkgs.nixlore.dev>
References: <69324@nixpkgs.nixlore.dev> <69324.patch.0bd80daf4709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69324#discussion_r329233851
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/peepdf/default.nix b/pkgs/tools/security/peepdf/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  postPatch = "sed -i 's/==/>=/' setup.py";
> +
> +  propagatedBuildInputs =
> +    with python3Packages; [ jsbeautifier colorama future pillow pythonaes ];
> +
> +  meta = {
> +    description = "Powerful Python tool to analyze PDF documents ";

```suggestion
    description = "Powerful Python tool to analyze PDF documents";
```

An odd space.
