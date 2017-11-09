From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netatalk: 3.1.7 -> 3.1.11
Date: Thu, 09 Nov 2017 05:06:09 +0000
Message-ID: <31377.c343048552@nixpkgs.nixlore.dev>
In-Reply-To: <31377@nixpkgs.nixlore.dev>
References: <31377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31377#issuecomment-343048552
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure exactly how to fix afpstats.py, I know that I need to add a runtime dependency on python2Packages.dbus... somehow, but I wasn't able to figure it out.

Packages built with `buildPythonPackage` automatically add all their python build inputs into `.py` programs (by patching them). This is not such a package, and corresponding action is generally achieved by:
```nix
{
  # Import wrapPythonPrograms function.
  nativeBuildInputs = [ pythonPackages.wrapPython ];
  # Export pythonPath.
  pythonPath = with pythonPackages; [ mpd pygtk dbus-python notify mutagen ];
  # Wrap all python programs in $out/bin.
  postInstall = "wrapPythonPrograms";
}
```

Here I've chosen to be more specific, and instead of wrapping all python programs I only add the path to dbus into `afpstats`:
```nix
{
  postInstall = ''
    buildPythonPath ${python.pkgs.dbus-python}
    patchPythonScript $out/bin/afpstats
  '';
}
```

> I'm also not sure whether I added the correct version of python to nativeBuildInputs, I mean the scripts work, but should it have been python27 instead of python2?

Usually we say just `python` which defaults to `python27`, and if we need another version it is specified in the `callPackage` argument in `all-packages.nix`.
