From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agenda: init at 1.0.12
Date: Wed, 29 Jan 2020 22:38:37 +0000
Message-ID: <78723.rc372670486@nixpkgs.nixlore.dev>
In-Reply-To: <78723.patch.008eb7cb75b8@nixpkgs.nixlore.dev>
References: <78723@nixpkgs.nixlore.dev> <78723.patch.008eb7cb75b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78723#discussion_r372670486
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/agenda/default.nix b/pkgs/applications/office/agenda/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru = {
> +    updateScript = pantheon.updateScript {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple, fast, no-nonsense to-do (task) list for elementary OS";

```suggestion
    description = "A simple, fast, no-nonsense to-do (task) list designed for elementary OS";
```

I believe a lot of the descriptions have that `designed for elementary OS`, so it would help with `nix search`
