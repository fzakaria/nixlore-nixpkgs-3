From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: update script for packages
Date: Mon, 08 May 2017 07:12:48 +0000
Message-ID: <25583.rc115185539@nixpkgs.nixlore.dev>
In-Reply-To: <25583.rc115153051@nixpkgs.nixlore.dev>
References: <25583@nixpkgs.nixlore.dev> <25583.rc115153051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25583#discussion_r115185539
X-GitHub-Login: FRidh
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

Its not a mandatory field, that's why I use `.get`. Note that this piece isn't used currently.
