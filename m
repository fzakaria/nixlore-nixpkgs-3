From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py3buddy: init at unstable-2019-09-29
Date: Sun, 27 Oct 2019 13:25:25 +0000
Message-ID: <72078.rc339342671@nixpkgs.nixlore.dev>
In-Reply-To: <72078.patch.b3a629cabc12@nixpkgs.nixlore.dev>
References: <72078@nixpkgs.nixlore.dev> <72078.patch.b3a629cabc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72078#discussion_r339342671
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3buddy/default.nix b/pkgs/development/python-modules/py3buddy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -D 99-ibuddy.rules $out/lib/udev/rules.d/99-ibuddy.rules
> +  '';
> +
> +  meta = {
> +    description = "Code to work with the iBuddy MSN figurine";
> +    homepage = "https://github.com/armijnhemel/py3buddy";
> +    license = with stdenv.lib.licenses; [ mit ];
> +    maintainers = with stdenv.lib.maintainers; [ prusnak ];

```suggestion
    maintainers = with maintainers; [ prusnak ];
```
