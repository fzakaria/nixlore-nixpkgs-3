From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Thu, 16 Jul 2020 16:47:05 +0000
Message-ID: <86589.rc455927140@nixpkgs.nixlore.dev>
In-Reply-To: <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev> <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#discussion_r455927140
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
> @@ -3,159 +3,193 @@
> [...]
> -    };
> -  };
> -</screen>
> -   The output can be pasted into <filename>pkgs/top-level/perl-packages.nix</filename> or wherever else you need it.
> +  If you are always using the script in places where <command>nix-shell</command> is available, you can embed the <command>nix-shell</command> invocation in the shebang like this:
> +  <programlisting>
> +  #!/usr/bin/env nix-shell
> +  #! nix-shell -i perl -p perlPackages.DBFile

```suggestion
  #! nix-shell -i perl -p perl perlPackages.DBFile
```

Sorry, missed this before. The `-i perl` just specifies the executable, we still need to add the perl packages as well.
