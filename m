From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app: init at 0.4.0
Date: Mon, 10 Oct 2016 19:09:34 +0000
Message-ID: <17554.rc82665124@nixpkgs.nixlore.dev>
In-Reply-To: <17554.rc81643630@nixpkgs.nixlore.dev>
References: <17554@nixpkgs.nixlore.dev> <17554.rc81643630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17554#discussion_r82665124
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app/default.nix b/pkgs/tools/security/nitrokey-app/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription  = ''
> +       The nitrokey-app provides a QT system tray widget with wich you can
> +       access the extra functionality of a Nitrokey Storage or Nitrokey Pro.
> +       See https://www.nitrokey.com/ for more information.
> +    '';
> +    homepage         = https://github.com/Nitrokey/nitrokey-app;
> +    repositories.git = https://github.com/Nitrokey/nitrokey-app.git;
> +    license          = stdenv.lib.licenses.gpl3;

ok, then add:

```
maintainer = stdenv.lib.maintainers.kaiha;
```

and 

you self to `lib/maintainers.nix`
