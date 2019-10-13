From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Sun, 13 Oct 2019 11:41:08 +0000
Message-ID: <66830.rc334274608@nixpkgs.nixlore.dev>
In-Reply-To: <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r334274608
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +  buildInputs = [
> +    readline
> +    tcl
> +    tk
> +  ];
> +
> +  preConfigure = "./autogen.sh ${builtins.concatStringsSep " " configureFlags}";

```suggestion
  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
```
