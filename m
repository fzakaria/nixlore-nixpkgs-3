From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Mon, 14 Jan 2019 18:04:26 +0000
Message-ID: <53433.c454102304@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-454102304
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see here's a snippet of your `Setup.hs`:
```
-- ---------------------------------------------------------------------
-- man page
-- ---------------------------------------------------------------------

buildManpage :: LocalBuildInfo -> IO ()
buildManpage lbi = do
  let darcs = buildDir lbi </> "darcs/darcs"
      manpage = buildDir lbi </> "darcs/darcs.1"
  manpageHandle <- openFile manpage WriteMode
  void $ runProcess darcs ["help","manpage"]
             Nothing Nothing Nothing (Just manpageHandle) Nothing

installManpage :: PackageDescription -> LocalBuildInfo
                  -> Verbosity -> CopyDest -> IO ()
installManpage pkg lbi verbosity copy =
    copyFiles verbosity
              (mandir (absoluteInstallDirs pkg lbi copy) </> "man1")
              [(buildDir lbi </> "darcs", "darcs.1")]
```
I'm not sure how I'd go about isolating that separately from the `MonadFail` problem; I'm not super familiar with the nix haskell infrastructure.  Off the top of my head, I wonder if the `darcs/` directory where it's trying to write that `darcs.1` file doesn't exist?  But I think that would mean that the `darcs/darcs` executable didn't get created ... or got created in a different location?
