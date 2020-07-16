From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Thu, 16 Jul 2020 15:50:32 +0000
Message-ID: <86589.rc455889948@nixpkgs.nixlore.dev>
In-Reply-To: <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev> <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#discussion_r455889948
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
> @@ -3,159 +3,185 @@
> [...]
> 
>    <para>
> -   Nix expressions for Perl packages can be generated (almost) automatically from CPAN. This is done by the program <command>nix-generate-from-cpan</command>, which can be installed as follows:
> +   When executing a Perl scripts, it is possible you get an error such as <literal>./myscript.pl: bad interpreter: /usr/bin/perl: no such file or directory</literal>. This happens when the script expects Perl to be installed at <filename>/usr/bin/perl</filename>, which is not the case for us. You can fix the script by changing the first line to:
> +  <programlisting>
> +  #!/usr/bin/env -S perl
> +  </programlisting>
> +  to take the Perl installation from the environment, or invoke Perl directly with:

```suggestion
  to take the Perl installation from the `PATH` environment variable, or invoke Perl directly with:
```
