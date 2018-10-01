From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 01 Oct 2018 12:00:41 +0000
Message-ID: <47594.rc221583150@nixpkgs.nixlore.dev>
In-Reply-To: <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r221583150
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      patchelf --set-rpath "$out/opt/lib:${rpath}" "$l"
> +    done
> +
> +    substituteInPlace \
> +      $out/share/applications/sourcetrail.desktop \
> +      --replace /usr/bin/ $out/bin/
> +
> +    # FIXME: not working

I can't seem to change the permission of default configuration files that are copied to the user's home directory upon first launch. Does anyone have a clue why this is happening?
