From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 03 Apr 2026 08:43:22 +0000
Message-ID: <506145.rc3032028738@nixpkgs.nixlore.dev>
In-Reply-To: <506145.patch.d1b65e9dc0dd@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev> <506145.patch.d1b65e9dc0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#discussion_r3032028738
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403084322.xCMUxsExOOL4CAa-A1qQJB39RI0OAroABqhNnD0AbqQ@z>

> diff --git a/pkgs/by-name/me/meta-package-manager/package.nix b/pkgs/by-name/me/meta-package-manager/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "meta-package-manager";
> +  version = "6.2.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Prefer `fetchFromGitHub` when possible.
