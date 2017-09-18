From: "CarlOlson" <CarlOlson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roswell: init at version 17.9.10.82
Date: Mon, 18 Sep 2017 00:17:14 +0000
Message-ID: <29478.c330104538@nixpkgs.nixlore.dev>
In-Reply-To: <29478@nixpkgs.nixlore.dev>
References: <29478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29478#issuecomment-330104538
X-GitHub-Login: CarlOlson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a problem with NixOS. When roswell is first run it downloads SBCL into the `~/.roswell` sub-directory. This executable expects the elf interpreter to be in `/lib`, thus doesn't run on NixOS. Patchelf won't work at install time because it is in the user directory...

Is there a standard solution to this problem? I'm looking into `buildFHSUserEnv`.

EDIT:
Got it working with `buildFHSUserEnv`, just working on ensuring it has the libraries needed to build SBCL. Still having trouble with glibc.
