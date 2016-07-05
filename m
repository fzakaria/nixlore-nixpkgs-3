From: "jackrsteiner" <jackrsteiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: json-glib-1.2.0 not installing on Darwin
Date: Tue, 05 Jul 2016 02:16:28 +0000
Message-ID: <16615.c230374514@nixpkgs.nixlore.dev>
In-Reply-To: <16615@nixpkgs.nixlore.dev>
References: <16615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16615#issuecomment-230374514
X-GitHub-Login: jackrsteiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed, but I don't understand. I don't think this answers the question:

```
INSTALLHDR OSEndianTypes.h
unifdef: /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/libkern/libkern/c++//OSEndianTypes.h: 187: Premature EOF (#if line 125 depth 1)
unifdef: Output may be truncated
Parse failure for /private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/libkern/libkern/c++//OSEndianTypes.h
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.rule:112: recipe for target '/nix/store/h18g2pnxyvfvac7m8a99v3b7fk7gg6ww-xnu-osx-10.9.5//System/Library/Frameworks/Kernel.framework/Versions/A/Headers/libkern/c++/OSEndianTypes.h' failed
make[6]: *** [/nix/store/h18g2pnxyvfvac7m8a99v3b7fk7gg6ww-xnu-osx-10.9.5//System/Library/Frameworks/Kernel.framework/Versions/A/Headers/libkern/c++/OSEndianTypes.h] Error 1
make[6]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi' failed
make[5]: *** [build_installhdrs_mi] Error 2
make[5]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern/c++'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_c++' failed
make[4]: *** [build_installhdrs_mi_recurse_into_c++] Error 2
make[4]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern/libkern'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_libkern' failed
make[3]: *** [build_installhdrs_mi_recurse_into_libkern] Error 2
make[3]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64/libkern'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.dir:64: recipe for target 'build_installhdrs_mi_recurse_into_libkern' failed
make[2]: *** [build_installhdrs_mi_recurse_into_libkern] Error 2
make[2]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/BUILD/obj/RELEASE_X86_64'
/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4/makedefs/MakeInc.top:308: recipe for target 'build_installhdrs_mi_bootstrap_RELEASE^X86_64^NONE' failed
make[1]: *** [build_installhdrs_mi_bootstrap_RELEASE^X86_64^NONE] Error 2
make[1]: Leaving directory '/private/var/folders/g3/3k_6n4w51msc48kdddf29sr40000gn/T/nix-build-xnu-osx-10.9.5.drv-0/xnu-2422.115.4'
Makefile:137: recipe for target 'installhdrs' failed
make: *** [installhdrs] Error 2
builder for ‘/nix/store/2jp5m53957lir7a42881qhx46j465pxa-xnu-osx-10.9.5.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/7ny3vxsv550lks4sfy95facx54hcs8yf-Libsystem-osx-10.9.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/30p9gxdmmb1fa1mrczndqqcr14bhyn27-configd-osx-10.8.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/39qaz2dqqwg0a1jx87a0klrg6gm35p9g-clang-wrapper-9.9.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/w2axc4qsw9ksy34vrj5b7nl7mydmiy33-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y6s1mjpavckzvr1v5zizmy9kx26wa29z-perl-5.22.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0ssg98k6v1zzsg2vcw1ppwf9jipmgbzx-python-2.7.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wq3gdd2pzs5x2aq468d2ib8nd56b59vk-python-2.7.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/grv1ia6pnamzhnmmdm99j1av6r6302q1-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sizn1xqyv8qldyp002zyfd3jhzq11m6j-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hs6hsjb3n5vih0j9dr8y8yibkjx5fdyx-stdenv-darwin.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/55ha1dlg344jfym2b2hi9dbdp3zn4nq4-json-glib-1.2.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/55ha1dlg344jfym2b2hi9dbdp3zn4nq4-json-glib-1.2.0.drv’ failed
```
