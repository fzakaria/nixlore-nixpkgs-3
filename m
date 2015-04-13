From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbdb-vcard-export: new package
Date: Mon, 13 Apr 2015 14:54:13 +0000
Message-ID: <6870.c92388719@nixpkgs.nixlore.dev>
In-Reply-To: <6870@nixpkgs.nixlore.dev>
References: <6870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6870#issuecomment-92388719
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry @jagajaga @thomas-morgan, I'm out of town for a couple weeks and haven't been on my computer as much as usual.

`emacs-packages.nix` is not strictly for packages that are on MELPA, we just reuse some of MELPA's infrastructure to build `package.el`-compatible packages.

I think the goal is to eventually move the standalone emacs packages (i.e. in `pkgs/applications/editors/emacs-modes`) to `emacs-packages.nix`. Here's how I would restructure your package for inclusion in `emacs-packages.nix`
```
bbdb-vcard-export = melpaBuild rec {
  pname = "bbdb-vcard-export";
  version = <date of commit>;
  src = fetchgit {
    url = "https://github.com/emacsmirror/bbdb-vcard-export.git";
    rev = "1e16ccbc1d070eac861886ef4b5a5643ec24fe74";
    sha256 = "1z6kn54gzx43wjv5vsm4bqd2zn86w5zxy59j2nqrgfi5wfz5pnd1";
  };

  packageRequires = [ bbdb ]; # emacs is added by default

  meta = {
    description = "Export BBDB as vCard files";
    homepage = http://www.emacswiki.org/emacs/bbdb-vcard-export.el;
    license = stdenv.lib.licenses.gpl2Plus;
  };
}
```
