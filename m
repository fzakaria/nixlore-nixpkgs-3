From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:16:57 +0000
Message-ID: <48637.rc226483479@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226483479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/switchboard/wrapper.nix b/pkgs/desktops/elementary/switchboard/wrapper.nix
> @@ -0,0 +1,18 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +
> +  postBuild = ''
> +    wrapProgram $out/bin/io.elementary.switchboard \
> +      --set SWITCHBOARD_PLUGS_PATH "$out/lib/switchboard"
> +  '';
> +
> +}

Mising `\n` on final line.
