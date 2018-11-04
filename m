From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 04 Nov 2018 23:16:56 +0000
Message-ID: <47059.c435717947@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-435717947
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished packaging `nautilus-python`. Did not include `configureFlags = [ "--enable-gtk-doc" ]` because it fails:
```
Traceback (most recent call last):
  File "/nix/store/mr6ssbhb4a946s2rscx9zqr5lhh79qa6-gtk-doc-1.28/bin/gtkdoc-mkhtml", line 51, in <module>
    sys.exit(mkhtml.run(options))
  File "/nix/store/mr6ssbhb4a946s2rscx9zqr5lhh79qa6-gtk-doc-1.28/share/gtk-doc/python/gtkdoc/mkhtml.py", line 101, in run
    shutil.copy(f, '.')
  File "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/lib/python2.7/shutil.py", line 133, in copy
    copyfile(src, dst)
  File "/nix/store/2brlr94ahy3a9mvcjy0qbqpv8zrb7b7s-python-2.7.15/lib/python2.7/shutil.py", line 97, in copyfile
    with open(dst, 'wb') as fdst:
IOError: [Errno 13] Permission denied: './right.png'
make[2]: *** [Makefile:620: index.sgml] Error 1
make[2]: Leaving directory '/build/nautilus-python-1.2.2/docs'
make[1]: *** [Makefile:490: all-recursive] Error 1
make[1]: Leaving directory '/build/nautilus-python-1.2.2'
make: *** [Makefile:397: all] Error 2
```
