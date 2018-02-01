From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Thu, 01 Feb 2018 20:19:06 +0000
Message-ID: <34188.rc165476202@nixpkgs.nixlore.dev>
In-Reply-To: <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r165476202
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  # Ensure that we are using a consistent package set
> +  extraBuildInputs = extraPackages py.pkgs;
> +
> +in with py.pkgs; buildPythonApplication rec {
> +  pname = "homeassistant";
> +  version = "0.62.1";
> +
> +  diabled = !isPy3k;

Forgot to remove this?
