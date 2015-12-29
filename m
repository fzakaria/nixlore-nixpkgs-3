From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urlwatch: username:password@url domains do not work
Date: Tue, 29 Dec 2015 13:29:43 +0000
Message-ID: <12021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12021
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the py3k patch for urlwatch (  `pkgs/tools/networking/urlwatch/default.nix` ) URLs with the pattern `http://username:password@localhost/` do not work.
urlwatch crashes with:
```
File "/nix/store/sv62w8czrr5pziwwkgi67xw2vbc3swrs-python3.4-urlwatch-1.18/bin/.urlwatch-wrapped", line 307, in <module>
raise exception
File "/nix/store/4z7g0rlc27nwyq1mfn57kiijnnqn2swk-python3-3.4.3/lib/python3.4/concurrent/futures/thread.py", line 54, in run
result = self.fn(*self.args, **self.kwargs)
File "/nix/store/sv62w8czrr5pziwwkgi67xw2vbc3swrs-python3.4-urlwatch-1.18/bin/.urlwatch-wrapped", line 288, in process_job
data = job.retrieve(timestamp, filter_func, headers, log)
File "/nix/store/sv62w8czrr5pziwwkgi67xw2vbc3swrs-python3.4-urlwatch-1.18/lib/python3.4/site-packages/urlwatch/handler.py", line 142, in retrieve
parts.password)).encode('base64').strip())
LookupError: 'base64' is not a text encoding; use codecs.encode() to handle arbitrary codecs
```
This issue does not occur when using python2 instead in the package Building:
``` nix
  nixpkgs.config.packageOverrides = pkgs: {
    urlwatch = with pkgs.pythonPackages; buildPythonPackage rec {
      name = "urlwatch-1.18";

      propagatedBuildInputs =  [ futures ];

      src = pkgs.fetchurl {
        url = "http://thp.io/2008/urlwatch/${name}.tar.gz";
        sha256 = "090qfgx249ks7103sap6w47f8302ix2k46wxhfssxwsqcqdl25vb";
      };

      postFixup = ''
        wrapProgram "$out/bin/urlwatch" --prefix "PYTHONPATH" : "$PYTHONPATH"
      '';
    };
  }
```
I am not sure what the inital idea was behind the patch to py3k and i am therefore not sure if i should open an PR for this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12021
