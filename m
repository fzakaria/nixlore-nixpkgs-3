From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tootstream
Date: Wed, 27 May 2020 16:06:44 +0000
Message-ID: <65187.rc431263489@nixpkgs.nixlore.dev>
In-Reply-To: <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
References: <65187@nixpkgs.nixlore.dev> <65187.patch.788e164cbd64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65187#discussion_r431263489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tootstream/default.nix b/pkgs/applications/misc/tootstream/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner  = "magicalraccoon";
> +    repo   = "tootstream";
> +    rev    = "${version}";
> +    sha256 = "00ajry7ac9a8x661bkk1hgp6afaqxc1x34w0wbad40bprdvdzhl3";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages;
> +    [click mastodonpy colored humanize emoji];

I believe this is the preferred multiline format
```suggestion
  propagatedBuildInputs = with python3Packages; [
    click
    mastodonpy
    colored
    humanize
    emoji
  ];
```
