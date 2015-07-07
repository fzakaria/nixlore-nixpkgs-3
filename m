From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre fails to build (QT incompatibility?)
Date: Tue, 07 Jul 2015 14:50:21 +0000
Message-ID: <7897.c119227014@nixpkgs.nixlore.dev>
In-Reply-To: <7897@nixpkgs.nixlore.dev>
References: <7897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7897#issuecomment-119227014
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calibre 2.31 fails to build for me again. Could this be related?
```
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:554:1: error: 'SubpixelAntialiasingType' in 'class QFontEngine' does not name a type
 QFontEngine::SubpixelAntialiasingType subpixelTypeFromMatch(FcPattern *match, bool useXftConf)
 ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp: In member function 'void QFontconfigDatabase::setupFontEngine(QFontEngineFT*, const QFontDef&) const':
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:864:21: error: 'class QFontEngineFT' has no member named 'forceAutoHint'
             engine->forceAutoHint = fc_autohint;
                     ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:879:13: error: 'SubpixelAntialiasingType' is not a member of 'QFontEngine'
             QFontEngine::SubpixelAntialiasingType subpixelType = QFontEngine::Subpixel_None;
             ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:879:51: error: expected ';' before 'subpixelType'
             QFontEngine::SubpixelAntialiasingType subpixelType = QFontEngine::Subpixel_None;
                                                   ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:880:43: error: 'NoSubpixelAntialias' is not a member of 'QFont'
             if (!(fontDef.styleStrategy & QFont::NoSubpixelAntialias))
                                           ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:881:17: error: 'subpixelType' was not declared in this scope
                 subpixelType = subpixelTypeFromMatch(match, useXftConf);
                 ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:881:71: error: 'subpixelTypeFromMatch' was not declared in this scope
                 subpixelType = subpixelTypeFromMatch(match, useXftConf);
                                                                       ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:882:36: error: 'subpixelType' was not declared in this scope
             engine->subpixelType = subpixelType;
                                    ^
/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/src/calibre/headless/fontconfig_database.cpp:884:39: error: 'Subpixel_None' is not a member of 'QFontEngine'
             format = (subpixelType == QFontEngine::Subpixel_None)
                                       ^
Makefile:1153: recipe for target 'fontconfig_database.o' failed
make: *** [fontconfig_database.o] Error 1
Error while executing: make -j4

Traceback (most recent call last):
  File "setup.py", line 99, in <module>
    sys.exit(main())
  File "setup.py", line 85, in main
    command.run_all(opts)
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/__init__.py", line 181, in run_all
    self.run_cmd(self, opts)
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/__init__.py", line 175, in run_cmd
    self.run_cmd(scmd, opts)
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/__init__.py", line 178, in run_cmd
    cmd.run(opts)
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/extensions.py", line 430, in run
    self.build_headless()
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/extensions.py", line 566, in build_headless
    self.check_call([make] + ['-j%d'%(cpu_count or 1)])
  File "/tmp/nix-build-calibre-2.31.0.drv-0/calibre-2.31.0/setup/extensions.py", line 502, in check_call
    subprocess.check_call(*args, **kwargs)
  File "/nix/store/z6vp5aix4ks1zdjdry7v7dahg8dd02sy-python-2.7.10/lib/python2.7/subprocess.py", line 540, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['make', '-j4']' returned non-zero exit status 2
builder for ‘/nix/store/psxfwzd3w8f3h7jiyg2f5ibdknd4csq6-calibre-2.31.0.drv’ failed with exit code 1
```
