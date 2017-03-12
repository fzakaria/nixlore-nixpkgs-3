From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evolution:configure script refers to /usr/bin/file
Date: Sun, 12 Mar 2017 18:33:09 +0000
Message-ID: <23757.c285964153@nixpkgs.nixlore.dev>
In-Reply-To: <23757@nixpkgs.nixlore.dev>
References: <23757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23757#issuecomment-285964153
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not exactly sure how this should be fixed. Or even if we should bother. Few packages in nixpkgs.git have been patched like this PR does, yet our packages work fine. Last time I looked at what configure does when "file" is available it seemed irrelevant for popular / modern platforms. But don't take my word for it, please do have a look for yourself.

I currently see these options:

1. Create a "file" hook that patches /usr/bin/file -> file in configure scripts. Every autotools package expression needs to add ```buildInputs = [ file ]``` to enable the hook. Lots of work.

2. Create a "file" hook like above but add it to stdenv itself. No extra per package work but "bloats" the stdenv. I don't know if anyone every wrote down requirements / scope of stdenv (@edolstra?). To me it seems to be designed to map directly onto building autotools packages, so perhaps adding "file" to stdenv can be seen as a bugfix even?

3. Create a new mechanism to tell Nix that this is an "autotools" package that will make it add the "file" hook and any other hooks/inputs that typical autotools package need. Perhaps that'd be something like extended stdenv's per build system: stdenvAutotools, stdenvCmake, stdenvQmake, stdenvPython...

4. Modify stdenv to simply remove the check for /usr/bin/file in configure scripts, if that check really is pointless.
