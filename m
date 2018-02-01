From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 23:24:47 +0000
Message-ID: <34494.rc165519484@nixpkgs.nixlore.dev>
In-Reply-To: <34494.rc165397712@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.rc165397712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165519484
X-GitHub-Login: dotlambda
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

Done. However, I find the assertion to be rather ugly.
