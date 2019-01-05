From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Sat, 05 Jan 2019 15:29:52 +0000
Message-ID: <53433.c451664813@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-451664813
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked on this a bit more.  With 40cf8a482d8e0f85dcd002a721b1dac7c28ae48c, I now get a weirder failure:

```
[222 of 224] Compiling Darcs.UI.Defaults ( src/Darcs/UI/Defaults.hs, dist/build/Darcs/UI/Defaults.o )
[223 of 224] Compiling Darcs.UI.RunCommand ( src/Darcs/UI/RunCommand.hs, dist/build/Darcs/UI/RunCommand.o )
[224 of 224] Compiling Darcs.UI.Commands.Help ( src/Darcs/UI/Commands/Help.hs, dist/build/Darcs/UI/Commands/Help.o )
dist/build/darcs/darcs.1: openFile: does not exist (No such file or directory)
builder for '/nix/store/j3q93kwc6glvs8y2zkz9vmyxrh11mjmi-darcs-2.14.1.drv' failed with exit code 1
error: build of '/nix/store/j3q93kwc6glvs8y2zkz9vmyxrh11mjmi-darcs-2.14.1.drv' failed
```

Not sure what that's about ... ?
