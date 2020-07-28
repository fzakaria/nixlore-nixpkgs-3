From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scikit-survival: init at 0.11
Date: Tue, 28 Jul 2020 08:55:16 +0000
Message-ID: <82410.rc461424936@nixpkgs.nixlore.dev>
In-Reply-To: <82410.patch.80748d278918@nixpkgs.nixlore.dev>
References: <82410@nixpkgs.nixlore.dev> <82410.patch.80748d278918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82410#discussion_r461424936
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-survival/default.nix b/pkgs/development/python-modules/scikit-survival/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  checkPhase = "
> +    pytest tests/
> +  ";
> +
> +  meta = with lib; {
> +    description = "Survival analysis built on top of scikit-learn";
> +    homepage = "https://github.com/sebp/scikit-survival";
> +    license = licenses.gpl3;

`licenses.gpl3` is deprecated, consider using `licenses.gpl3Only` or `licenses.gpl3Plus`.
