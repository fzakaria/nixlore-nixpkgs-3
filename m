From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kbuild incompatible with "nix-shell -p qt5.full"
Date: Tue, 28 Feb 2017 22:59:27 +0000
Message-ID: <22945.c283189192@nixpkgs.nixlore.dev>
In-Reply-To: <22945@nixpkgs.nixlore.dev>
References: <22945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22945#issuecomment-283189192
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The multiple-outputs code moves ./bin to the 'dev' output, breaking the pkg-config file.

Isn't using moveToOutput just a recipe for disaster (in general)? After the build process has embedded paths into the build artifacts then we move the files around?! I feel our multiple-outputs mechanism is expensive in turns of man hours. It saves some megabytes but breaks a lot of code :-( \</rant\>

Anyway, I tried to do a test with adding "-bindir $dev/bin" (and "-hostbindir $dev/bin") to configureFlags. (I didn't want to sed the .pc file after the fact.) But I'm stopped by:
```
$ nix-build -A qt5.qtbase
...
WARNING: substitution variables should be valid bash names,
  "configureFlags+" isn't and therefore was skipped; it might be caused
  by multi-line phases in variables - see #14907 for details.
```
I did the same in a nix-shell, to bypass that variable expansion bug (above). The result is that qt places *some* binaries into ```$dev/bin```, but not the 'moc' tool. That stays put in ```$out/bin```. Too bad.
