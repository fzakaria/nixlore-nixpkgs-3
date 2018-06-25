From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generated/options-db.xml parse error
Date: Mon, 25 Jun 2018 17:46:23 +0000
Message-ID: <42578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I don't really know what to say about this other than I'm trying to upgrade from the latest (git) nixpkgs.
```
generated/options-db.xml:35760: parser error : Opening and ending tag mismatch: literal line 35758 and para
</para><para>
       ^
generated/options-db.xml:35766: parser error : Opening and ending tag mismatch: literal line 35758 and listitem
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                        ^
generated/options-db.xml:35766: parser error : Opening and ending tag mismatch: para line 35755 and varlistentry
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                                       ^
generated/options-db.xml:49422: parser error : Opening and ending tag mismatch: listitem line 35755 and variablelist
      </filename></member></simplelist></listitem></varlistentry></variablelist>
                                                                               ^
generated/options-db.xml:49422: parser error : Opening and ending tag mismatch: varlistentry line 35755 and appendix
lename></member></simplelist></listitem></varlistentry></variablelist></appendix
                                                                               ^
generated/options-db.xml:49424: parser error : Premature end of data in tag variablelist line 3

^
generated/options-db.xml:49424: parser error : Premature end of data in tag appendix line 3

^
./manual.xml:45: element include: XInclude error : could not load generated/options-db.xml, and no fallback was found
builder for '/nix/store/rqiil2vr3wiw14l2wbg3bjgy1frbwj83-nixos-manual-combined.drv' failed with exit code 1
cannot build derivation '/nix/store/kzkdz6dyqhyjgya0v8sidc2imlvyk7is-nixos-manpages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gx7im2zwc4js7dgzga0185n3pci8h2xq-nixos-manual.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7j95jczdp99d5kh41a7j7ngbhfi2fzmk-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qlfab3sxync1nvnn47ygsv08mlbk7vg6-nixos-system-okinan-18.09.git.656dc51.drv': 1 dependencies couldn't be built
error: build of '/nix/store/qlfab3sxync1nvnn47ygsv08mlbk7vg6-nixos-system-okinan-18.09.git.656dc51.drv' failed
```
### Steps to reproduce
Download latest (git) nixpkgs, attempt to upgrade from that.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.2, NixOS, 18.09.git.a73a941 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos, nixpkgs-18.09pre143801.5ac6ab091a4"`
warning: Nix search path entry '/home/okina/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42578
