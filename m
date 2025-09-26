From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyplot not working in ipython
Date: Fri, 26 Sep 2025 18:28:40 +0000
Message-ID: <80147.c3339956545@nixpkgs.nixlore.dev>
In-Reply-To: <80147@nixpkgs.nixlore.dev>
References: <80147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80147#issuecomment-3339956545
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a troubleshooting section `QT_Issues` to the `Python` wiki page ([link](https://nixos.wiki/wiki/Python#QT_Issues), with additional context). My solution was to wrap my python env in a `pkgs.symlinkJoin` using `pkgs.makeWrapper`:

```
myPythonEnvWithQt = pkgs.symlinkJoin {
  name = "python-env-with-qt";
  paths = [ myPythonEnv ];
  buildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    # Wrap python to include Qt environment variables
    wrapProgram $out/bin/python \
      --prefix QT_PLUGIN_PATH : "${pkgs.qt5.qtbase.bin}/${pkgs.qt5.qtbase.qtPluginPrefix}" \
      --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.qt5.qtbase ]}"
  '';
}
```
(AI used in creation of the above code snippet)
