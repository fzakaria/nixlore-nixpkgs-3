From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: patch unpure /usr/bin/perl
Date: Sun, 26 May 2019 13:15:43 +0000
Message-ID: <62068.rc287597701@nixpkgs.nixlore.dev>
In-Reply-To: <62068.rc287591624@nixpkgs.nixlore.dev>
References: <62068@nixpkgs.nixlore.dev> <62068.rc287591624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62068#discussion_r287597701
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -20,7 +20,8 @@ perlPackages.buildPerlPackage rec {
>      substituteInPlace ddclient \
>        --replace 'in the output of ifconfig' 'in the output of ip addr show' \
>        --replace 'ifconfig -a'               '${iproute}/sbin/ip addr show' \
> -      --replace 'ifconfig $arg'             '${iproute}/sbin/ip addr show $arg'
> +      --replace 'ifconfig $arg'             '${iproute}/sbin/ip addr show $arg' \
> +      --replace '/usr/bin/perl'		    '${perl}/bin/perl'

@mmahut Back to being confused :confused: 
Looking at the git history I see the most recent commit being 6ccc6c7cd11534c6a5f3e83e6c31b6cbdc07114f...
```
~/nixpkgs> git checkout 6ccc6c7cd11534c6a5f3e83e6c31b6cbdc07114f
~/nixpkgs> nix-build -A ddclient
/nix/store/m1lqbvzh4yqnb46hwrjqxnfxybpr433m-perl5.28.0-ddclient-3.9.0
~/nixpkgs> head -1 /nix/store/m1lqbvzh4yqnb46hwrjqxnfxybpr433m-perl5.28.0-ddclient-3.9.0/bin/ddclient 
#!/nix/store/isirn78igzhrpi0rsvjml26rm1hsbwqp-perl-5.28.0/bin/perl -w -I/nix/store/isirn78igzhrpi0rsvjml26rm1hsbwqp-perl-5.28.0/lib/perl5/site_perl -I/nix/store/pz567ql199j8slid15g9mqhclkwxcmkj-perl5.28.0-IO-Socket-SSL-2.060/lib/perl5/site_perl -I/nix/store/d4m0jxhp63a8s9ac4yjk8sl0nfpfdpyr-perl5.28.0-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/b0h9hrfsvzpc4yizpqd55rgbhbjgzcwk-perl5.28.0-Net-SSLeay-1.85/lib/perl5/site_perl -I/nix/store/9cxlyb1p8f2nnly55m3w6qapxcz76v83-perl5.28.0-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/r9g6mszrfri0yq7a85b9i4v4s9kqsf67-perl5.28.0-Data-Validate-IP-0.27/lib/perl5/site_perl -I/nix/store/am9x0hjv4pgwjwc8zqc2k8rjdn38as29-perl5.28.0-NetAddr-IP-4.079/lib/perl5/site_perl -I/nix/store/adqnv2qki4fgkhjf3s8xr8kb68gxyagr-perl5.28.0-JSON-PP-2.97001/lib/perl5/site_perl -I/nix/store/isirn78igzhrpi0rsvjml26rm1hsbwqp-perl-5.28.0/lib/perl5/site_perl -I/nix/store/pz567ql199j8slid15g9mqhclkwxcmkj-perl5.28.0-IO-Socket-SSL-2.060/lib/perl5/site_perl -I/nix/store/d4m0jxhp63a8s9ac4yjk8sl0nfpfdpyr-perl5.28.0-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/b0h9hrfsvzpc4yizpqd55rgbhbjgzcwk-perl5.28.0-Net-SSLeay-1.85/lib/perl5/site_perl -I/nix/store/9cxlyb1p8f2nnly55m3w6qapxcz76v83-perl5.28.0-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/r9g6mszrfri0yq7a85b9i4v4s9kqsf67-perl5.28.0-Data-Validate-IP-0.27/lib/perl5/site_perl -I/nix/store/am9x0hjv4pgwjwc8zqc2k8rjdn38as29-perl5.28.0-NetAddr-IP-4.079/lib/perl5/site_perl -I/nix/store/adqnv2qki4fgkhjf3s8xr8kb68gxyagr-perl5.28.0-JSON-PP-2.97001/lib/perl5/site_perl -I/nix/store/isirn78igzhrpi0rsvjml26rm1hsbwqp-perl-5.28.0/lib/perl5/site_perl -I/nix/store/pz567ql199j8slid15g9mqhclkwxcmkj-perl5.28.0-IO-Socket-SSL-2.060/lib/perl5/site_perl -I/nix/store/d4m0jxhp63a8s9ac4yjk8sl0nfpfdpyr-perl5.28.0-Mozilla-CA-20180117/lib/perl5/site_perl -I/nix/store/b0h9hrfsvzpc4yizpqd55rgbhbjgzcwk-perl5.28.0-Net-SSLeay-1.85/lib/perl5/site_perl -I/nix/store/9cxlyb1p8f2nnly55m3w6qapxcz76v83-perl5.28.0-Digest-SHA1-2.13/lib/perl5/site_perl -I/nix/store/r9g6mszrfri0yq7a85b9i4v4s9kqsf67-perl5.28.0-Data-Validate-IP-0.27/lib/perl5/site_perl -I/nix/store/am9x0hjv4pgwjwc8zqc2k8rjdn38as29-perl5.28.0-NetAddr-IP-4.079/lib/perl5/site_perl -I/nix/store/adqnv2qki4fgkhjf3s8xr8kb68gxyagr-perl5.28.0-JSON-PP-2.97001/lib/perl5/site_perl -I/nix/store/m1lqbvzh4yqnb46hwrjqxnfxybpr433m-perl5.28.0-ddclient-3.9.0/lib/perl5/site_perl
```
So `patchShebangs` is doing its job as of that commit, which is the most recent. Since nothing has changed in `ddclient` then what has changed causing `patchShebangs` in `ddclient` to no longer work, and is the problem more widespread than `ddclient`?
