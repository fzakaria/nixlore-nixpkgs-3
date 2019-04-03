From: "Meptl" <Meptl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.8.3 -> 0.8.12
Date: Wed, 03 Apr 2019 20:23:38 +0000
Message-ID: <58824.rc271916633@nixpkgs.nixlore.dev>
In-Reply-To: <58824.patch.a87ef4fa01db@nixpkgs.nixlore.dev>
References: <58824@nixpkgs.nixlore.dev> <58824.patch.a87ef4fa01db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58824#discussion_r271916633
X-GitHub-Login: Meptl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -2,31 +2,34 @@
> [...]
>  
>    checkPhase = ''
> -    HOME=$TMPDIR \
> -      pytest \
> -        -k 'not test_man_completion and not test_indir and not test_xonsh_party and not test_foreign_bash_data and not test_script and not test_single_command_no_windows and not test_redirect_out_to_file and not test_sourcefile and not test_printname and not test_printfile'
> +    HOME=$TMPDIR pytest -k 'not test_repath_backslash and not test_os and not test_man_completion and not test_builtins and not test_main and not test_ptk_highlight'
> +    HOME=$TMPDIR pytest -k 'test_builtins or test_main' --reruns 5
> +    HOME=$TMPDIR pytest -k 'test_ptk_highlight'

Running this one separately is something that xonsh does as well. See xonsh/run-tests.xsh.
