From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 04:45:43 +0000
Message-ID: <85827.rc550395640@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc550364088@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc550364088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550395640
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  # resholve's primary dependency is this developer build of the oil shell.
> +  oildev = python27.pkgs.buildPythonPackage rec {

> The Oil shell already has a binary user package included here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/oil/default.nix

I did a search for `oilshell` and didn't found anything, know I now why. And this is my main point of separating, because oilshell seems a interesting project and I would like to test it sometime.
