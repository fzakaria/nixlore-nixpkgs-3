From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 13:18:40 +0000
Message-ID: <44515.c410704855@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410704855
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
propagatedBuildInputs does not seem to work as expected.

1. implemented in nonlibc [here](https://github.com/siriobalmelli/nonlibc/blob/a69f9cc54ed2e0f2f9ce6ba4f92a324a5704f6ca/default.nix#L39)

1. added to propagatedBuildInputs in xdpacket [here](https://github.com/siriobalmelli/xdpacket/blob/6181432e84b0a29b7337acb1baa545e5c5993bc6/default.nix#L46)

## results

1. from a `nix-shell -I ~` in xdpacket:

```bash
[nix-shell:~/xdpacket]$ pkg-config --modversion nonlibc
0.2.4

[nix-shell:~/xdpacket]$ pkg-config --modversion liburcu
Package liburcu was not found in the pkg-config search path.
Perhaps you should add the directory containing `liburcu.pc'
to the PKG_CONFIG_PATH environment variable
No package 'liburcu' found

[nix-shell:~/xdpacket]$
```

1. from a `nix-shell` in nonlibc:

```bash
[nix-shell:~/nonlibc]$ pkg-config --modversion liburcu
0.10.1

[nix-shell:~/nonlibc]$ 
```
