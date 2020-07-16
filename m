From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add section on running ad-hoc Perl programs to the nixpkgs manual
Date: Thu, 16 Jul 2020 16:45:22 +0000
Message-ID: <86589.rc455926036@nixpkgs.nixlore.dev>
In-Reply-To: <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
References: <86589@nixpkgs.nixlore.dev> <86589.patch.6093372069e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86589#discussion_r455926036
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.xml b/doc/languages-frameworks/perl.xml
> @@ -3,159 +3,193 @@
> [...]
> - <section xml:id="ssec-generation-from-CPAN">
> -  <title>Generation from CPAN</title>
> + <section xml:id="ssec-perl-running">
> +  <title>Running perl programs on the shell</title>
> 
>    <para>
> -   Nix expressions for Perl packages can be generated (almost) automatically from CPAN. This is done by the program <command>nix-generate-from-cpan</command>, which can be installed as follows:
> +   When executing a Perl scripts, it is possible you get an error such as <literal>./myscript.pl: bad interpreter: /usr/bin/perl: no such file or directory</literal>. This happens when the script expects Perl to be installed at <filename>/usr/bin/perl</filename>, which is not the case when using Perl from nixpkgs. You can fix the script by changing the first line to:

```suggestion
   When executing a Perl script, it is possible you get an error such as <literal>./myscript.pl: bad interpreter: /usr/bin/perl: no such file or directory</literal>. This happens when the script expects Perl to be installed at <filename>/usr/bin/perl</filename>, which is not the case when using Perl from nixpkgs. You can fix the script by changing the first line to:
```
