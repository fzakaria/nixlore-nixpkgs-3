From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: init at 0.6.0
Date: Thu, 31 Oct 2019 07:06:10 +0000
Message-ID: <72010.rc340984464@nixpkgs.nixlore.dev>
In-Reply-To: <72010.patch.fbb03606c2f1@nixpkgs.nixlore.dev>
References: <72010@nixpkgs.nixlore.dev> <72010.patch.fbb03606c2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72010#discussion_r340984464
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cmake-format/default.nix b/pkgs/development/tools/cmake-format/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, flake8
> +, jinja2
> +, pylint
> +, pyyaml
> +}:
> +
> +buildPythonApplication rec {
> +  pname = "cmake_format";

I see upstream use two naming formats, `cmake_format` and `cmake-format`. I think for Nix, the most important thing is that the attrname and pkgname should match (currently they don't).
