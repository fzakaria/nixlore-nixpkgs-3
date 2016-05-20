From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-manpages fail to build
Date: Fri, 20 May 2016 14:09:40 +0000
Message-ID: <15580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15580
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nixos-rebuild test` with latest nixpkgs fails with the following error message:

```
building path(s) ‘/nix/store/4ac1c3vya9kdvfkn2cl30263maxzxp25-nixos-manpages’
./man-pages.xml validates
/nix/store/bmahpgk6zwy54n912kh69mka5sla2wzf-stdenv/setup: line 868: 12118 Killed                  xsltproc --nonet --xinclude --param man.output.in.separate.dir 1 --param man.output.base.dir "'$out/share/man/'" --param man.endnotes.are.numbered 0 --param man.break.after.slash 1 --stringparam target.database.document "/nix/store/spd04nkgsxvghm4yz2i39mw1in5pd916-manual-olinkdb/olinkdb.xml" /nix/store/h6cjllv29vykagqy9fik0f2mbipwsrla-docbook-xsl-ns-1.78.1/xml/xsl/docbook/manpages/docbook.xsl ./man-pages.xml
builder for ‘/nix/store/12iwqx50gxdxkwy4vm37kn2mla0ggnzn-nixos-manpages.drv’ failed with exit code 137
```

Looks like the man pages are broken somehow. Any ideas on how to fix it (or atleast work around this, otherwise I cannot update the system) are welcome :) 
### Steps to reproduce

Run `nixos-rebuild test` with the latest nixpkgs master.
## Technical details
- System: NixOS with latest nixpkgs master (16.03.git.d231868M (Emu))
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.de3538c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15580
