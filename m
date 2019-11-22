From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.cadquery: init at 2.0RC0 & cq-editor: init at 0.1RC1
Date: Fri, 22 Nov 2019 11:14:47 +0000
Message-ID: <66254.rc349546965@nixpkgs.nixlore.dev>
In-Reply-To: <66254.patch.f033c3470fcf@nixpkgs.nixlore.dev>
References: <66254@nixpkgs.nixlore.dev> <66254.patch.f033c3470fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66254#discussion_r349546965
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cq-editor/default.nix b/pkgs/applications/graphics/cq-editor/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # requires X server
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "CadQuery GUI editor based on PyQT";
> +    homepage = https://github.com/CadQuery/CQ-editor;
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.costrouc maintainers.marcus7070 ];

```suggestion
    maintainers = with maintainers; [ costrouc marcus7070 ];
```
