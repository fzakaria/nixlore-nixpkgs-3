From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: Convert generate-libreoffice-srcs from Bash to Python
Date: Mon, 19 Sep 2016 15:49:00 +0000
Message-ID: <18755.rc79422545@nixpkgs.nixlore.dev>
In-Reply-To: <18755.rc79328314@nixpkgs.nixlore.dev>
References: <18755@nixpkgs.nixlore.dev> <18755.rc79328314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18755#discussion_r79422545
X-GitHub-Login: chris-martin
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

Fair, will do.
