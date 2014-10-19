From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Sun, 19 Oct 2014 17:54:06 +0000
Message-ID: <4594.c59658103@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-59658103
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[x] NixOS independanant user services(that also work on osx) similar to
https://github.com/kiberpipa/nix-rehash/tree/master/nix-services

On Sun, Oct 19, 2014 at 7:50 PM, Nicolas B. Pierron <
notifications@github.com> wrote:

> This pull request is made to bootstrap a variant of NixOS, which is
> dedicated at managing the home directory of users. This new project is
> called NixUP (Nix User Profile), and the goals are the following:
> - [✓] Generate an activation script.
> - [✗] Abstract for the creation of resource files. (similar to
>   environment.etc)
> - [✗] Option to list installed packages. (similar to system.packages)
> - [✗] Command line tool to manage profiles generations and updates.
>   (similar to nixos-rebuild)
> - [✗] Command line tool to write / read option definition without
>   using an editor. (no legacy yet)
> - [✗] Mock compatibility modules to use some NixOS modules in NixUP.
> - [✗] Include NixUP modules as submodules of NixOS option
>   users.extraUser.<name?>
>
> ---
>
> You can merge this Pull Request by running
>
>   git pull https://github.com/nbp/nixpkgs-2 nixup
>
> Or view, comment on, or merge it at:
>
>   https://github.com/NixOS/nixpkgs/pull/4594
> Commit Summary
> - Start a configuration management tool based on Nix to manage User
>   Profiles.
>
> File Changes
> - _A_ nixup/default.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-0 (17)
> - _A_ nixup/lib/eval-config.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-1 (24)
> - _A_ nixup/lib/from-env.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-2 (4)
> - _A_ nixup/modules/module-list.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-3 (4)
> - _A_ nixup/modules/nixpkgs.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-4 (96)
> - _A_ nixup/modules/user/activation.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-5 (102)
> - _A_ nixup/modules/user/build.nix
>   https://github.com/NixOS/nixpkgs/pull/4594/files#diff-6 (50)
>
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/4594.patch
> - https://github.com/NixOS/nixpkgs/pull/4594.diff
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/4594.

##

-----BEGIN PGP PUBLIC KEY BLOCK-----
Version: GnuPG v1.4.11 (GNU/Linux)

mQENBFEY1PEBCADPOfERF2wo4qeoq9L1m2z4pKfWqNd4B6BsoFUWPNd7BXmY+9JG
jJddSkmYobWec7XjAFTBL0Xbttt+rK9SIED2dCOmU1FYMQElhGlM3PNA3kaiQFeV
ijgH318GCfZzDd0dWa5TN/IshVeWXwgngsIEmZTVf1VSeb3eO3B8Fxe3zsSLUq0b
71MmU5eLVP9pMkm5V5BTYp+lV70FIekKygkKq+uTDo1csWUatbs4Qvgv37Bymy2t
oTwOBXGoinQk5N/6asR1jWs3vKv0L0SruoZy/kEG/jXb4l2OZUP85EVMganYKouE
OchVmcmhBdWV+t3HK4r2ATfyEcMRzvzSflA1ABEBAAG0Jkpha2EgSHVkb2tsaW4g
PGpha2FodWRva2xpbkBnbWFpbC5jb20+iQE+BBMBAgAoBQJRGNTxAhsDBQkB4TOA
BgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRD6Zxi5hZclKnXNCACLOKa8abQp
eTWv9SXUwC7LVM5pP2mXcgn+Ipqr6YWBdLx4Iij0YlvUok9VeKvwTpUlT+cx++o3
wCM3AYrUyJE+zrtw49lInUmutz9seqJLU895oq+D+UuGoORrLBpEZrYR5f83uUmQ
E3Z1ZmWrNGXYtITWDtVZD/KauMF2nkPcmy/XaYXhd4WHD81DGNlKtGAHig6A3Phc
8Mr0A4yLDeRQJm8lCFEsxMJUNTupgY+ybbsMfVGx1gQvvGOTioV8CLCoRchUCCcm
YPArFg40KzIDSNjwdo9EVZDnlPx1hbOppfQydxP+JVnZsqoYmVY4UhIWi/NfOl3V
UMjl338INW1zuQENBFEY1PEBCADRSIfelOMjaTH7IfpMFFUc5Gys//njFnW9QAUg
wyfs2AFxUp6vKQ7nxXQiJXVhKTwe9iqo+oGxaHp4AeTjC7vXsfMuF5g5lfttbAo3
YEobEe6OG5so41nbwan6SyeIIQ2AmQqJBw8TKKMSec2qUN0Pw7iZRs0o9uJM/obG
DPsAsMOQgNLxJyMCP7X2jBtDXxkMFVHMmk50Tl3h3Fi9qWuNxgTXjs0tUvKkXiu2
Pco952jnm7HpCIKBek2pqR/UJXXb5qxy5G6Lc0qaMWZ5GKnSMTJmTY6Xl44EnaLK
zh0rqgF9qpoWck470ZbiGASMtB008hy2l0cyxUfvDaS3tY4hABEBAAGJASUEGAEC
AA8FAlEY1PECGwwFCQHhM4AACgkQ+mcYuYWXJSoT6AgAkvzvC0EGmeCR3cn9O3Gf
yG00Kqk9/1gJvlphis7AAce8iUgU+4xd94Vp0u8rghpdy88xKN5lF1W2YZQmmBaf
AVe6b7TOg6kxc3GKkVsWDxNyQKkpB46BwefIGaSljH7502X9aEWosrqWyJJNYCtt
QDit4BysX0Ww3Ka5Rx6ZFhC9ybPKoW2i8JwpyBaXDt7R2k+PC/ClBf9qzL+sb2es
zh/zCMVKNdm8KUITHU/5lgn2qZpUFZwiASPCMGGFP9u8g6UKeUTYTPD+GWaHIW63
RAgNIAffxx0M1r3P/2ipkAdI3NX/1iBKDQNG8Odsf+BswFKrNCnyUDdLPvJAhODS
gw==
=tmrm
-----END PGP PUBLIC KEY BLOCK-----
