From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:11:47 +0000
Message-ID: <66254.rc349545897@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.41d28d0ca4e9@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.41d28d0ca4e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349545897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-qt/default.nix b/pkgs/development/python-modules/pytest-qt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # tests require X server
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "pytest support for PyQt and PySide applications";
> +    homepage = http://github.com/pytest-dev/pytest-qt;
> +    license = licenses.mit;
> +    maintainers = [ maintainers.costrouc ];

```suggestion
    maintainers = with maintainers; [ costrouc ];
```
