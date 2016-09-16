From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 0.9.0rc2 -> 0.9.0rc3
Date: Fri, 16 Sep 2016 15:28:53 +0000
Message-ID: <18647.rc79193048@nixpkgs.nixlore.dev>
In-Reply-To: <18647.rc79120386@nixpkgs.nixlore.dev>
References: <18647@nixpkgs.nixlore.dev> <18647.rc79120386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18647#discussion_r79193048
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap.sh b/pkgs/development/interpreters/python/wrap.sh
> @@ -65,7 +65,8 @@ wrapPythonProgramsIn() {
>                  # above. The script will set PYTHONPATH and PATH variables.!
>                  # (see pkgs/build-support/setup-hooks/make-wrapper.sh)
>                  local -a wrap_args=("$f"
> -                                 --prefix PATH ':' "$program_PATH")
> +                                    --prefix PYTHONPATH ':' "$program_PYTHONPATH"
> +                                    --prefix PATH ':' "$program_PATH")

 moved this commit to separate PR: https://github.com/NixOS/nixpkgs/pull/18667
