From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/doc/manual:_handle_unescaped_`<=E2=80=A6>`_in_nixos_modul?= =?utf-8?q?e_descriptions?=
Date: Tue, 21 May 2019 09:58:37 +0000
Message-ID: <61800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61800
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When adding a nixos module option with a "<…>" inside the description, docbook complains loudly about wrongly closed tags:
```
⇒  nix-build nixos/release.nix -A manpages.x86_64-linux
these derivations will be built:
  /nix/store/mdc1snp1km5y963xc8xw8s5x6w39c3iq-options-db.xml.drv
  /nix/store/6p294xw0frkajlj27dk20wa732pyx4ps-generated-docbook.drv
  /nix/store/729zam31kvlb7b9267mfbrqm99df0vr9-nixos-manual-combined.drv
  /nix/store/xl8vg8w0ykf4g7pnkpsk6wpy4iqksfmg-manual-olinkdb.drv
  /nix/store/w2y87icgfnykcxly87kyxfxcpkp0izj9-nixos-manpages.drv
building '/nix/store/mdc1snp1km5y963xc8xw8s5x6w39c3iq-options-db.xml.drv'...
intermediate.xml:30885: parser error : Opening and ending tag mismatch: name line 30884 and para
</para></nixos:option-description><para><emphasis>Type:</emphasis> string or lis
       ^
intermediate.xml:30885: parser error : Opening and ending tag mismatch: para line 30884 and nixos:option-description
</para></nixos:option-description><para><emphasis>Type:</emphasis> string or lis
                                  ^
intermediate.xml:30891: parser error : Opening and ending tag mismatch: option-description line 30884 and listitem
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                        ^
intermediate.xml:30891: parser error : Opening and ending tag mismatch: listitem line 30884 and varlistentry
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                                       ^
intermediate.xml:59111: parser error : Opening and ending tag mismatch: varlistentry line 30884 and variablelist
      </filename></member></simplelist></listitem></varlistentry></variablelist>
                                                                               ^
intermediate.xml:59111: parser error : Opening and ending tag mismatch: variablelist line 3 and appendix
lename></member></simplelist></listitem></varlistentry></variablelist></appendix
                                                                               ^
intermediate.xml:59113: parser error : Premature end of data in tag appendix line 3

^
unable to parse intermediate.xml
note: keeping build directory '/tmp/nix-build-options-db.xml.drv-1'
builder for '/nix/store/mdc1snp1km5y963xc8xw8s5x6w39c3iq-options-db.xml.drv' failed with exit code 6
cannot build derivation '/nix/store/6p294xw0frkajlj27dk20wa732pyx4ps-generated-docbook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/729zam31kvlb7b9267mfbrqm99df0vr9-nixos-manual-combined.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w2y87icgfnykcxly87kyxfxcpkp0izj9-nixos-manpages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/w2y87icgfnykcxly87kyxfxcpkp0izj9-nixos-manpages.drv' failed
```
The underlying error was hard to spot, see https://github.com/NixOS/nixpkgs/pull/61717#discussion_r285944547.

Could we escape htmlspecialchars we consume from the nixos module option, instead of demanding them to be escaped manually?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61800
