From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Mon, 15 Dec 2014 00:41:58 +0000
Message-ID: <5335.c66938005@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66938005
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For start i will try in docker and let's see what happens there. Thanks,
let's try to fix this.

> blow away this Arch install and go ahead and switch the machine to NixOS.

Nixos is cool, but let's make nix as portable as possible ;)

On Mon, Dec 15, 2014 at 1:35 AM, Richard Wallace notifications@github.com
wrote:

> The build does not use a chroot. The version of nix is 1.8pre3919_f43a8ed.
> To reproduce, you should be able to follow these steps
> - use Arch Linux (might be reproducible on other distros, but that is what
>   I'm using on this particular machine)
> - curl https://nixos.org/nix/install | sh
> - nix-channel --update && nix-env --upgrade
> - nix-shell -p haskellPackages.ghc -I nixpkgs=nixpkgs/upstream --option
>   use-binary-caches false
>
> I hope you (or someeone else) can reproduce it. If not, maybe I'll just
> blow away this Arch install and go ahead and switch the machine to NixOS.
>
> On Sun, Dec 14, 2014 at 4:49 PM, Jaka Hudoklin notifications@github.com
> wrote:
>
> > Hmm currently i have no idea what could be wrong. Can you check in
> > /etc/nix/nix.conf and see if build-use-chroot = true if it's true, try
> > to
> > set to false and let's see what happens. Which version of nix are you
> > using
> > and can you give me any instructions how could i reproduce this?
> >
> > On Mon, Dec 15, 2014 at 12:20 AM, Richard Wallace <
> > notifications@github.com>
> > wrote:
> >
> > > As I mentioned, all network access, including DNS resolution, works
> > > fine
> > > except when nix is trying to build packages. Maybe the nix build is
> > > trying
> > > to use a something other than the system resolv.conf for resolution?
> > > On Dec 14, 2014 4:08 PM, "Jaka Hudoklin" notifications@github.com
> > > wrote:
> > >
> > > > Are you having /etc/resolv.conf with correct nameservers set?
> > > > On Dec 15, 2014 12:05 AM, "Jaka Hudoklin" jakahudoklin@gmail.com
> > > > wrote:
> > > >
> > > > > Are you sure you are not having networking problems, looks like no
> > > > > files
> > > > > could be downloaded?
> > > > > On Dec 14, 2014 10:15 PM, "Richard Wallace" <
> > > > > notifications@github.com>
> > > > >
> > > > > wrote:
> > > > >
> > > > > > I've been trying to build the latest master on Arch Linux,
> > > > > > without
> > > > > > much
> > > > > > success. It seems like, during the build, the network becomes
> > > > > > inaccessible
> > > > > > and the source cannot be downloaded.
> > > > > >
> > > > > > To build I am trying to run
> > > > > >
> > > > > > nix-shell -p haskellPackages.ghc -I nixpkgs=nixpkgs/upstream
> > > > > > --option
> > > > > > use-binary-caches false
> > > > > >
> > > > > > and get this output http://pastebin.com/5CWBGKJB.
> > > > > > nixpkgs/upstream
> > > > > > is
> > > > > > a clean clone of NixOS/nixpkgs master. I'm able to access the
> > > > > > network
> > > > > > from
> > > > > > the shell both before and after, so it's not a network problem.
> > > > > >
> > > > > > —
> > > > > > Reply to this email directly or view it on GitHub
> > > > > > https://github.com/NixOS/nixpkgs/issues/5335.
> > > >
> > > > —
> > > > Reply to this email directly or view it on GitHub
> > > > https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66934670.
> > >
> > > —
> > > Reply to this email directly or view it on GitHub
> > > https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66935141.
> >
> > ##
> >
> > -----BEGIN PGP PUBLIC KEY BLOCK-----
> > Version: GnuPG v1.4.11 (GNU/Linux)
> >
> > mQENBFEY1PEBCADPOfERF2wo4qeoq9L1m2z4pKfWqNd4B6BsoFUWPNd7BXmY+9JG
> > jJddSkmYobWec7XjAFTBL0Xbttt+rK9SIED2dCOmU1FYMQElhGlM3PNA3kaiQFeV
> > ijgH318GCfZzDd0dWa5TN/IshVeWXwgngsIEmZTVf1VSeb3eO3B8Fxe3zsSLUq0b
> > 71MmU5eLVP9pMkm5V5BTYp+lV70FIekKygkKq+uTDo1csWUatbs4Qvgv37Bymy2t
> > oTwOBXGoinQk5N/6asR1jWs3vKv0L0SruoZy/kEG/jXb4l2OZUP85EVMganYKouE
> > OchVmcmhBdWV+t3HK4r2ATfyEcMRzvzSflA1ABEBAAG0Jkpha2EgSHVkb2tsaW4g
> > PGpha2FodWRva2xpbkBnbWFpbC5jb20+iQE+BBMBAgAoBQJRGNTxAhsDBQkB4TOA
> > BgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRD6Zxi5hZclKnXNCACLOKa8abQp
> > eTWv9SXUwC7LVM5pP2mXcgn+Ipqr6YWBdLx4Iij0YlvUok9VeKvwTpUlT+cx++o3
> > wCM3AYrUyJE+zrtw49lInUmutz9seqJLU895oq+D+UuGoORrLBpEZrYR5f83uUmQ
> > E3Z1ZmWrNGXYtITWDtVZD/KauMF2nkPcmy/XaYXhd4WHD81DGNlKtGAHig6A3Phc
> > 8Mr0A4yLDeRQJm8lCFEsxMJUNTupgY+ybbsMfVGx1gQvvGOTioV8CLCoRchUCCcm
> > YPArFg40KzIDSNjwdo9EVZDnlPx1hbOppfQydxP+JVnZsqoYmVY4UhIWi/NfOl3V
> > UMjl338INW1zuQENBFEY1PEBCADRSIfelOMjaTH7IfpMFFUc5Gys//njFnW9QAUg
> > wyfs2AFxUp6vKQ7nxXQiJXVhKTwe9iqo+oGxaHp4AeTjC7vXsfMuF5g5lfttbAo3
> > YEobEe6OG5so41nbwan6SyeIIQ2AmQqJBw8TKKMSec2qUN0Pw7iZRs0o9uJM/obG
> > DPsAsMOQgNLxJyMCP7X2jBtDXxkMFVHMmk50Tl3h3Fi9qWuNxgTXjs0tUvKkXiu2
> > Pco952jnm7HpCIKBek2pqR/UJXXb5qxy5G6Lc0qaMWZ5GKnSMTJmTY6Xl44EnaLK
> > zh0rqgF9qpoWck470ZbiGASMtB008hy2l0cyxUfvDaS3tY4hABEBAAGJASUEGAEC
> > AA8FAlEY1PECGwwFCQHhM4AACgkQ+mcYuYWXJSoT6AgAkvzvC0EGmeCR3cn9O3Gf
> > yG00Kqk9/1gJvlphis7AAce8iUgU+4xd94Vp0u8rghpdy88xKN5lF1W2YZQmmBaf
> > AVe6b7TOg6kxc3GKkVsWDxNyQKkpB46BwefIGaSljH7502X9aEWosrqWyJJNYCtt
> > QDit4BysX0Ww3Ka5Rx6ZFhC9ybPKoW2i8JwpyBaXDt7R2k+PC/ClBf9qzL+sb2es
> > zh/zCMVKNdm8KUITHU/5lgn2qZpUFZwiASPCMGGFP9u8g6UKeUTYTPD+GWaHIW63
> > RAgNIAffxx0M1r3P/2ipkAdI3NX/1iBKDQNG8Odsf+BswFKrNCnyUDdLPvJAhODS
> > gw==
> > =tmrm
> > -----END PGP PUBLIC KEY BLOCK-----
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66936182.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66937793.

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
