From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: sort components when writing them out
Date: Tue, 27 Feb 2018 08:44:07 +0000
Message-ID: <35835.rc170849082@nixpkgs.nixlore.dev>
In-Reply-To: <35835.patch.ec4575f7c149@nixpkgs.nixlore.dev>
References: <35835@nixpkgs.nixlore.dev> <35835.patch.ec4575f7c149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35835#discussion_r170849082
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -14,6 +14,7 @@
>  # Then, a Nix attribute set mapping component name to dependencies is created.
>  
>  from urllib.request import urlopen
> +import collections

I think `from collections import OrderedDict` would look prettier.
