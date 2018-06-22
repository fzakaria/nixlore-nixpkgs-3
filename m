From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.monty: init at 1.0.2
Date: Fri, 22 Jun 2018 12:16:00 +0000
Message-ID: <42367.rc197427868@nixpkgs.nixlore.dev>
In-Reply-To: <42367.patch.e84a8bf83d64@nixpkgs.nixlore.dev>
References: <42367@nixpkgs.nixlore.dev> <42367.patch.e84a8bf83d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42367#discussion_r197427868
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --replace 'def test_which(self):' '#' \
> +      --replace 'py = which("python")' '#' \
> +      --replace 'self.assertEqual(os.path.basename(py), "python")' '#' \
> +      --replace 'self.assertEqual("/usr/bin/find", which("/usr/bin/find"))' '#' \
> +      --replace 'self.assertIs(which("non_existent_exe"), None)' '#' \
> +  '';
> +
> +  meta = with stdenv.lib; {

Please provide a short description (in field `description`), too.
