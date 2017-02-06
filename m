From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 06 Feb 2017 23:13:11 +0000
Message-ID: <22497.rc99709614@nixpkgs.nixlore.dev>
In-Reply-To: <22497@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#discussion_r99709614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -26314,6 +26314,25 @@ in {
>      };
>    };
>  
> +  vim-vint = buildPythonPackage rec {

The linter looks like an executable not a python library to me. We usually do not put applications into `python-packages.nix` but into a dedicate file, which is referenced in `all-packages.nix`.
