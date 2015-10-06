From: "fictitious" <fictitious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: dependency on gcc and others
Date: Tue, 06 Oct 2015 03:28:26 +0000
Message-ID: <10244.c145732001@nixpkgs.nixlore.dev>
In-Reply-To: <10244@nixpkgs.nixlore.dev>
References: <10244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10244#issuecomment-145732001
X-GitHub-Login: fictitious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regard to gcc - if I'm not mistaken, it keeps path to c compiler and all the flags that were used when perl was compiled, so that perl modules written in C and installed later would be compiled by the same compiler with the same flags. 

Brief description of Config can be found here http://search.cpan.org/~shay/perl-5.20.3/configpm , 
list of all confg variables is documented here: http://perl5.git.perl.org/perl.git/blob/HEAD:/Porting/Glossary 

TL;DR it's there so that any random perl code can know exactly how this particular perl installation was configured.
