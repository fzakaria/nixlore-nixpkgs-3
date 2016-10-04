From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.time manpage broken
Date: Tue, 04 Oct 2016 08:15:04 +0000
Message-ID: <18986.c251323233@nixpkgs.nixlore.dev>
In-Reply-To: <18986@nixpkgs.nixlore.dev>
References: <18986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18986#issuecomment-251323233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
# ./tools/misc/man-db/default.nix
 configureFlags = [
   "--disable-setuid"
   "--localstatedir=/var"
   # Don't try /etc/man_db.conf by default, so we avoid error messages.
   "--with-config-file=\${out}/etc/man_db.conf"
   "--with-systemdtmpfilesdir=\${out}/lib/tmpfiles.d"
   "--with-eqn=${groff}/bin/eqn"
   "--with-neqn=${groff}/bin/neqn"
   "--with-nroff=${groff}/bin/nroff"
   "--with-pic=${groff}/bin/pic"
   "--with-refer=${groff}/bin/refer"
   "--with-tbl=${groff}/bin/tbl"
 ];
```
