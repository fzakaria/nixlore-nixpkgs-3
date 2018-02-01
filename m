From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 15:51:05 +0000
Message-ID: <34494.rc165397712@nixpkgs.nixlore.dev>
In-Reply-To: <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165397712
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/parse-requirements.py b/pkgs/servers/home-assistant/parse-requirements.py
> @@ -0,0 +1,75 @@
> [...]
> +import subprocess
> +import os
> +import sys
> +import json
> +import re
> +from pkg_resources import Requirement, RequirementParseError
> +
> +VERSION = '0.62.1'

parse this from the `default.nix`?
