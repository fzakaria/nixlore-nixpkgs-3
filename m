From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot import opencv python module
Date: Sat, 06 Jul 2019 01:25:59 +0000
Message-ID: <64363.c508887275@nixpkgs.nixlore.dev>
In-Reply-To: <64363@nixpkgs.nixlore.dev>
References: <64363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64363#issuecomment-508887275
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IRC Logs as I sifted through stuff.

    <omnipotententity> I'm having what is probably an easy to solve issue.  I'm trying to run a python
    script that is importing opencv using the module 'cv2'.  I attempted to add pythonPackages37.opencv
    to my nix.shell file (along with other dependencies) and the module cv2 is still not being found.
    Furthermore, $PYTHONPATH doesn't seem to contain a path to the package folder in /nix/store and
    /nix/store itself doesn't seem to have a folder for the python package.
    <omnipotententity> Any hints?
    <omnipotententity> ok, I've figured out why there isn't a python37 folder for it in the nix store.  It's
    because python37Packages.opencv chain calls into the standard opencv install process with a python
    flag set.  And I do have two opencv folders in nix store, one for the runtime one for the package.
    <omnipotententity> But I can't figure out where the built module lives in either of these folders.
    <omnipotententity> however, it seems like toPythonModule is supposed to name things properly?
    <omnipotententity> According to https://github.com/NixOS/nixpkgs/issues/45506 I should always
    use python.withPackages.  This does not seem to help me at the moment though.  I get the same
    behavior.
    <{^_^}> #45506 (by tolstikh, 45 weeks ago, closed): Cannot have OpenCV binding for python 2 and
    python 3 active at the same time
