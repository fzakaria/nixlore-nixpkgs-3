From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Tue, 30 Jul 2019 20:38:53 +0000
Message-ID: <63673.rc308931478@nixpkgs.nixlore.dev>
In-Reply-To: <63673.rc304580228@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev> <63673.rc304580228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#discussion_r308931478
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codespell/default.nix b/pkgs/development/tools/codespell/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    # We don't want to be affected by the presence of these
> +    rm -r codespell_lib setup.cfg
> +    # test_command assumes too much about the execution environment
> +    pytest --pyargs codespell_lib.tests -k "not test_command"
> +  '';
> +
> +  meta = {
> +    description = "Fix common misspellings in text files";

You're right, that's better. I chose the first sentence of the upstream README.
