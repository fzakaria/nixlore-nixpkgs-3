From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add python packages
Date: Fri, 28 Jun 2019 00:00:53 +0000
Message-ID: <63692.rc298412734@nixpkgs.nixlore.dev>
In-Reply-To: <63692.patch.e2e80a141ced@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev> <63692.patch.e2e80a141ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692#discussion_r298412734
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/entrypoint2/default.nix b/pkgs/development/python-modules/entrypoint2/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    substituteInPlace ./entrypoint2/__init__.py \
> +      --replace "except UsageError, e:" "except UsageError as e:"
> +  '';
> +
> +  propagatedBuildInputs = [ decorator ];
> +  checkInputs = [ EasyProcess nose pathpy ];
> +
> +  checkPhase = "nosetests";

```suggestion
  checkPhase = ''
    runPhase preCheck
    nosetests
    runPhase postCheck
  '';
```

So that we don't lose the pre and post phases :)
