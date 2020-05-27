From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Wed, 27 May 2020 16:07:03 +0000
Message-ID: <65187.rc431263714@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r431263714
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tootstream/default.nix b/pkgs/applications/misc/tootstream/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname   = "tootstream";
> +  version = "0.3.7";
> +
> +  src = fetchFromGitHub {
> +    owner  = "magicalraccoon";
> +    repo   = "tootstream";
> +    rev    = "${version}";

```suggestion
    rev    = version;
```
