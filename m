From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmind: 7.5-update1 -> 8-update8
Date: Mon, 20 May 2019 11:36:42 +0000
Message-ID: <61224.rc285546939@nixpkgs.nixlore.dev>
In-Reply-To: <61224.rc284817083@nixpkgs.nixlore.dev>
References: <61224@nixpkgs.nixlore.dev> <61224.rc284817083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61224#discussion_r285546939
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmind/default.nix b/pkgs/applications/misc/xmind/default.nix
> @@ -1,42 +1,70 @@
> [...]
>      wrapProgram $out/libexec/XMind \
>        --prefix LD_LIBRARY_PATH : "${libPath}"
> 
> -    substituteInPlace "$out/bin/XMind" \
> -       --replace '/usr/lib/xmind' "$out/libexec"
> +    # Inspired by https://aur.archlinux.org/cgit/aur.git/tree/?h=xmind
> +    cat >$out/bin/XMind <<EOF
> +      #! ${stdenv.shell}

@Infinisil good point, fixed :+1:
