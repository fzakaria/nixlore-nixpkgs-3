From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Thu, 16 Jul 2020 15:52:48 +0000
Message-ID: <86589.rc455891605@nixpkgs.nixlore.dev>
In-Reply-To: <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev> <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#discussion_r455891605
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
> @@ -3,159 +3,185 @@
> [...]
> -    };
> -  };
> -</screen>
> -   The output can be pasted into <filename>pkgs/top-level/perl-packages.nix</filename> or wherever else you need it.
> +   When the script is using a Perl library that is not installed globally, you might get an error such as <literal>Can't locate DB_File.pm in @INC (you may need to install the DB_File module)</literal>. In that case, you can use <command>nix-shell</command> to start an ad-hoc shell with that library installed, for instance:
> +  <screen>
> +  <prompt>$ </prompt>nix-shell -p perl -p perlPackages.DBFile --run ./myscript.pl
> +  </screen>

Its also possible to combine both, by using a shebang like

```
#!/usr/bin/env nix-shell
#! nix-shell -i perl -p perlPackages.DBFile
```

which might be worth mentioning. The tradeoff is that its not portable to non-nix systems and is a bit slow since `nix-shell` needs to be executed every time the script is executed.
