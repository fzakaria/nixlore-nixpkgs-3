From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fwupd: 1.2.1 -> 1.2.3
Date: Sat, 05 Jan 2019 03:44:10 +0000
Message-ID: <53425.c451624679@nixpkgs.nixlore.dev>
In-Reply-To: <53425@nixpkgs.nixlore.dev>
References: <53425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53425#issuecomment-451624679
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, well that's easy enough to fix (pushed commit doing so).

What's the goal with the separate "lib" output here, anyway?

I'm not sure what uses fwupd (gnome-software?),
would this maybe make libfwupd users have difficulties
using the plugins?

-----

(mini-rant, don't mind me...)

BTW **gah** at another piece of software with a dynamic plugin system
that is, in practice, entirely resolved at compile-time...
and the rest of the use cases are all install/deploy-time.

So no reason to have search directories of shared libraries
that are totally-going-to-work-TM,
concern yourself with how plugins are 'discovered';
similarly no need for blacklist configuration files...
just include the ones you need?
(best way to blacklist code is to never have it on your computer in the
first place :P)

O:)

On Fri, 04 Jan 2019 18:38:34 -0800, Jan Tojnar <notifications@github.com> wrote:
> Is seems like the issue is that the newly added plug-ins are in `lib` output instead of `out`.
>
> ```ShellSession
> $ git checkout channels/nixos-unstable-small
> $ du --human-readable $(nix-build -A fwupd.all) --summarize 
> 2,0M	/nix/store/d92li0fnkyxdyr98xccwxiw2pm2l4h8p-fwupd-1.2.1
> 3,7M	/nix/store/cyjma8cf68lg1rcdli55w61rlhw8lnky-fwupd-1.2.1-lib
> 272K	/nix/store/dh33r3xnykrhjh0nvilfaxwf6qsidslq-fwupd-1.2.1-dev
> 976K	/nix/store/502c6qikkfq08sy71g86bac3wqbc1kwf-fwupd-1.2.1-devdoc
> 24K	/nix/store/rvvrly90n0c0gqw2dqmc2w9jisdl0va4-fwupd-1.2.1-man
> 52K	/nix/store/0fvw17z4w3rv0kqxcpbmi43rm1vcxs81-fwupd-1.2.1-installedTests
> $ nix path-info -S /nix/store/d92li0fnkyxdyr98xccwxiw2pm2l4h8p-fwupd-1.2.1 /nix/store/cyjma8cf68lg1rcdli55w61rlhw8lnky-fwupd-1.2.1-lib
> /nix/store/cyjma8cf68lg1rcdli55w61rlhw8lnky-fwupd-1.2.1-lib	  232096728
> /nix/store/d92li0fnkyxdyr98xccwxiw2pm2l4h8p-fwupd-1.2.1    	  570954824
> $ git checkout dtzWill/update/fwupd-1.2.3
> $ du --human-readable $(nix-build -A fwupd.all) --summarize 
> 11M	/nix/store/79dn0g3wnnghk4bx6b75vxdhmmfkamg0-fwupd-1.2.3
> 272K	/nix/store/9aphq7lr2k6rnim1i843n0hgli2if01y-fwupd-1.2.3-dev
> 992K	/nix/store/s23vnalm4gp0bgh1h6hbnjpcankiv7r8-fwupd-1.2.3-devdoc
> 24K	/nix/store/ahppw5jh7nbib2yhx76cxbaycf0rg1bm-fwupd-1.2.3-man
> 52K	/nix/store/4z7zwmnnl8mvk7w8x52qcim9ncg8lncr-fwupd-1.2.3-installedTests
> $ nix path-info -S /nix/store/79dn0g3wnnghk4bx6b75vxdhmmfkamg0-fwupd-1.2.3
> /nix/store/79dn0g3wnnghk4bx6b75vxdhmmfkamg0-fwupd-1.2.3	  575884792
> ```
>
>
>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53425#issuecomment-451621133Non-text part: text/html
