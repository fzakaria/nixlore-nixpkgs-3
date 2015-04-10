From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build gtkstyle support for qt with runtime enable/disable
Date: Fri, 10 Apr 2015 15:26:16 +0000
Message-ID: <7306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7306
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per irc discussion with @ttuegel and @lethalman:

gtkstyle support is currently disabled in qt, but if you enable it as an end-user (so that your qt apps look sane in gnome) you have to recompile all qt apps. There ought to be a way to enable/disable gtkstyle support at runtime, but still compile it with hydra to avoid user rebuilds.

transcript:
```
11:06 < bdimcheff> is there a way to have hydra build versions of dependencies with and without an optional dependency?  I have qt4 = pkgs.qt4.override { gtkStyle = true; }; in my config b/c I want qt 
                   apps to use my gtk theme, but that requires a ton of extra compilation... it'd be nice if hydra could build both with and without gtk support.
11:08 < Lethalman> there is a way
11:08 < Lethalman> but that also means hydra has to do lots of other compilation :)
11:11 < ttuegel> Lethalman: we may want to look at multiple outputs for that case, in particular. iirc, qt detects the gtkstyle plugin at runtime, so if we could split out that plugin, it would 
                 increase the build dependencies, but not the runtime or the closure size
11:11 < bdimcheff> yeah it's admittedly a selfish request, but I have to imagine that some nontrivial number of people want gtk support
11:11 < bdimcheff> oh interesting
11:11 < Lethalman> ttuegel, ah that would be the thing to do
11:11 < Lethalman> ttuegel, should be doable with a nixos option and some env variable I guess
11:12 < bdimcheff> I didn't realize it could be separated like that in qt
11:12 < ttuegel> Lethalman: if i understand multiple outputs correctly, we could just have gtkstyle live in some second output such that `qt4` is Qt 4 and `qt4.gtkstyle` is the plugin
11:13 < ttuegel> bdimcheff: not at build time, but i think they can be packaged separately for runtime. lots of qt stuff is like that
11:13 < Lethalman> ttuegel, ah you mean multi output, that should be fine yes
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7306
