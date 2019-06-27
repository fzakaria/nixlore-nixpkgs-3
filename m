From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Thu, 27 Jun 2019 22:33:34 +0000
Message-ID: <63863.rc298395305@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298372300@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298372300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298395305
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yggdrasil/default.nix b/pkgs/tools/networking/yggdrasil/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "yggdrasil-go";
> +    rev = "v${version}";
> +    sha256 = "0cbj9hqrgn93jlybf3mfpffb68yyizxlvrsh1s5q21jv2lhhjcwj";
> +  };
> +
> +  modSha256 = "1r942mqlq9lqxizxi33768jp4j706mwa2fliz0qbkh98r4ri2292";
> +
> +  subPackages = [ "." ];

removing this yields this error:
`contrib/config/yggdrasilconf.go:65:14: cannot use flag.Arg(1) (type string) as type []string in assignment`
