From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 05:01:51 +0000
Message-ID: <18755.rc79328314@nixpkgs.nixlore.dev>
In-Reply-To: <18755.patch.754836ab4c91@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev> <18755.patch.754836ab4c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#discussion_r79328314
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py b/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py
> @@ -0,0 +1,268 @@
> [...]
> +    """
> +    with open('./libreoffice-srcs-additions.json') as f:
> +        return json.load(f)
> +
> +
> +def apply_additions(xs, additions):
> +    for x in xs:
> +        yield {**x, **additions.get(x['name'], {})}

I don't know, maybe if the problem you want to fix is low readability of the bash script to people with weak knowledge of bash, `**x` thing in Python could be worth a comment like «merge two hashtables into one» for people who don't write Python.

Oh, I see you have `dict_merge`, using it instead of `**x` would be self-documenting.
