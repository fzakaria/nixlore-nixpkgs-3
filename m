From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: init at 1.9.4
Date: Fri, 02 Mar 2018 14:21:37 +0000
Message-ID: <36212.rc171858558@nixpkgs.nixlore.dev>
In-Reply-To: <36212.patch.7ebdeb02d0b5@nixpkgs.nixlore.dev>
References: <36212@nixpkgs.nixlore.dev> <36212.patch.7ebdeb02d0b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36212#discussion_r171858558
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/1.9.nix b/pkgs/tools/admin/ansible/1.9.nix
> @@ -0,0 +1,51 @@
> [...]
> +      owner = "pallets";
> +      repo = "jinja";
> +      rev = version;
> +      sha256 = "0m6g6fx6flxb6hrkw757mbx1gxyrmj50w27m2afdsvmvz0zpdi2a";
> +    };
> +  });
> +in buildPythonPackage rec {
> +  version = "1.9.4";

Sorry, this is an unsupported version of ansible: https://docs.ansible.com/ansible/2.4/release_and_maintenance.html#release-status

If you still need this version, you can put it into `packageOverrides` or a `default.nix` for consumption in nix-shell.
