From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: init at 0.9.7
Date: Fri, 13 Jul 2018 09:55:25 +0000
Message-ID: <43447.rc202302123@nixpkgs.nixlore.dev>
In-Reply-To: <43447.rc202290667@nixpkgs.nixlore.dev>
References: <43447@nixpkgs.nixlore.dev> <43447.rc202290667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43447#discussion_r202302123
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lollypop-portal/default.nix b/pkgs/misc/lollypop-portal/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  postFixup = ''
> +    buildPythonPath "$out/libexec/lollypop-portal $pythonPath"
> +
> +    wrapProgram $out/libexec/lollypop-portal \

Yep, produces almost the same wrapper file (the order of variables is slightly different).
