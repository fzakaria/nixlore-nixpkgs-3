From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 20 Oct 2016 14:18:42 +0000
Message-ID: <16540.rc84292557@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r84292557
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/developer.nix b/pkgs/development/tools/xcbuild/developer.nix
> @@ -1,8 +1,116 @@
> [...]
> +    InputFileTypes = ["sourcecode.yacc"];
> +    ExecPath = "${yacc}/bin/yacc";
> +    BuiltinJambaseRuleName = "ProcessUsingYacc";
> +    ExecDescription = "Yacc $(InputFile)";
> +    ProgressDescription = "Yaccing $(CommandProgressByType) files";
> +    IsArchitectureNeutral = "YES";
> +    Options = [
> +	{   Name = "YACC_GENERATED_FILE_STEM";

Why is this not indented?
