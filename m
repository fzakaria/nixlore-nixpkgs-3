From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: unstable-2018-03-25 -> unstable-2019-02-13
Date: Thu, 14 Feb 2019 10:24:56 +0000
Message-ID: <55737.rc256771923@nixpkgs.nixlore.dev>
In-Reply-To: <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
References: <55737@nixpkgs.nixlore.dev> <55737.patch.5cb13523a4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55737#discussion_r256771923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -8,9 +8,10 @@
>  , gnome2
>  , libxslt
>  , python
> +, python27Packages

Never mix `python` and `pythonPackages` – they can point to completely different versions. Either use `python.pkgs` or `pythonPackages`. Also it is a good idea to use `python2` or `python3` to be specific.
