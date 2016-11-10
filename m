From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 22:39:56 +0000
Message-ID: <16540.rc87502326@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87502326
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,170 @@
> [...]
> +      Identifier = "com.apple.compilers.yacc";
> +      Type = "Tool";
> +      Name = "Yacc";
> +      InputFileTypes = [ "sourcecode.yacc" ];
> +      ExecDescription = "Yacc $(InputFile)";
> +    }
> +    {
> +      Identifier = "com.apple.compilers.lex";

I think it generally looks good now, but did you get my comment earlier asking for some small commentary on where these things come from? Something like "This based mostly on https://github.com/facebook/xcbuild/tree/master/Specifications blah blah blah, but I had to change X for reasons Y and Z"
