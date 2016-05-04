From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.stack seems to have incorrect runtime dependencies
Date: Wed, 04 May 2016 17:40:35 +0000
Message-ID: <15216.c216943708@nixpkgs.nixlore.dev>
In-Reply-To: <15216@nixpkgs.nixlore.dev>
References: <15216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15216#issuecomment-216943708
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks, that's perfect!

@copumpkin: That seems like a good trick.  If I understand correctly, after you stick the SHA in a string in one of the source files, that same SHA will end up in the binary, and will trigger the normal runtime-dependence detection (which scans the binary).

It looks like the first step will be to send a PR to Stack to refactor it so that it has a single place where it stores the `"git"` string.  Right now, it unfortunately references "git" in a bunch of places (also `"git-update"`).
```
[ ~/stack/src/Stack] 
$ git ls-files "*.hs" | xargs grep \"git\"
Config.hs:            RPTGit commit -> cloneAndExtract "git" ["--recursive"] ["reset", "--hard"] commit
New.hs:            catch (callProcess $ Cmd (Just dir) "git" menv ["init"])
PackageIndex.hs:                   (readInNull suDir "git" menv cloneArgs Nothing)
PackageIndex.hs:                    (Cmd (Just acfDir) "git" menv ["fetch","--tags","--depth=1"])
PackageIndex.hs:                readInNull suDir "git" menv cloneArgs Nothing
PackageIndex.hs:                (readInNull acfDir "git" menv ["tag","-v","current-hackage"]
PackageIndex.hs:         tryProcessStdout (Just dir) menv "git" ["rev-parse","current-hackage^{}"]
PackageIndex.hs:             "git" menv ["archive","--format=tar","-o",tarFileTmp,"current-hackage"]
PackageIndex.hs:isGitInstalled = flip doesExecutableExist "git"
Setup.hs:    -- runCmd (Cmd (Just destDir) "pacman" menv ["-Sy", "--noconfirm", "git"]) Nothing
Types/Config.hs:        mgit <- o ..:? "git"
Types/Config.hs:    toJSON (PLRemote x (RPTGit y)) = toJSON $ T.unwords ["git", x, y]
Types/Config.hs:            <$> o ..: "git"
Types/Config.hs:            "git" -> return Git
Types/Config.hs:    toJSON Git = toJSON ("git" :: Text)
Upgrade.hs:        remote <- liftIO $ readProcess "git" ["ls-remote", repo, "master"] []
Upgrade.hs:                runCmd (Cmd (Just tmp) "git" menv args) Nothing
```
