From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: fix missing dependencies
Date: Sun, 09 Dec 2018 23:21:14 +0000
Message-ID: <51534.rc240058829@nixpkgs.nixlore.dev>
In-Reply-To: <51534.rc240004315@nixpkgs.nixlore.dev>
References: <51534@nixpkgs.nixlore.dev> <51534.rc240004315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51534#discussion_r240058829
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bowtie2/default.nix b/pkgs/applications/science/biology/bowtie2/default.nix
> @@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1zl3cf327y2p7p03cavymbh7b00djc7lncfaqih33n96iy9q8ibp";
>    };
>  
> -  buildInputs = [ zlib tbb ];
> +  buildInputs = [ zlib tbb python perl ];

Strange, it does patch the shebangs which makes it available at runtime for me?
```
nix-shell -p bowtie2 --pure --command 'bowtie2 2>&1 | head'
No index, query, or output file specified!
Bowtie 2 version 2.3.4.3 by Ben Langmead (langmea@cs.jhu.edu, www.cs.jhu.edu/~langmea)
Usage:
  bowtie2 [options]* -x <bt2-idx> {-1 <m1> -2 <m2> | -U <r> | --interleaved <i>} [-S <sam>]

  <bt2-idx>  Index filename prefix (minus trailing .X.bt2).
             NOTE: Bowtie 1 and Bowtie 2 indexes are not compatible.
  <m1>       Files with #1 mates, paired with files in <m2>.
             Could be gzip'ed (extension: .gz) or bzip2'ed (extension: .bz2).
  <m2>       Files with #2 mates, paired with files in <m1>.

```
