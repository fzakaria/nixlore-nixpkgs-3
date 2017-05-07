From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Sun, 07 May 2017 20:25:26 +0000
Message-ID: <25583.rc115153051@nixpkgs.nixlore.dev>
In-Reply-To: <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.patch.fa8ee5d09b5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115153051
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -0,0 +1,221 @@
> [...]
> +    # Collect meta data
> +    license = str(_extract_license(json))
> +    license = license if license != "UNKNOWN" else None
> +    summary = str(json['info'].get('summary')).strip('.')
> +    summary = summary if summary != "UNKNOWN" else None
> +    #description = str(json['info'].get('description'))
> +    #description = description if description != "UNKNOWN" else None
> +    homepage = json['info'].get('home_page')

Is this field mandatory on pypi?
