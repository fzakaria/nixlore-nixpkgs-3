From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: init at 0.8.0
Date: Mon, 06 Jan 2020 02:19:03 +0000
Message-ID: <76997.rc363138310@nixpkgs.nixlore.dev>
In-Reply-To: <76997.patch.710a48751a4d@nixpkgs.nixlore.dev>
References: <76997@nixpkgs.nixlore.dev> <76997.patch.710a48751a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76997#discussion_r363138310
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook postCheck
> +  '';
> +  # on CPU, these expect artifacts from previous GPU run
> +
> +  meta = with stdenv.lib; {
> +    description = "Scikit-learn compatible neural net library using Pytorch";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ bcdarwin ];

please add homepage, otherwise LGTM
