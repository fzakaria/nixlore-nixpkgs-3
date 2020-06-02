From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Tue, 02 Jun 2020 10:00:27 +0000
Message-ID: <41149.rc433761885@nixpkgs.nixlore.dev>
In-Reply-To: <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev> <41149.patch.c663436531f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#discussion_r433761885
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-python-libraries b/maintainers/scripts/update-python-libraries
> @@ -36,6 +38,8 @@ PRERELEASES = False
>  import logging
>  logging.basicConfig(level=logging.INFO)
>  
> +github = Github()

This should accept a github token or it runs into rate limits quick.
