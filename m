From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram & friends depend on linux kernel shebang feature
Date: Thu, 04 Apr 2019 09:30:51 +0000
Message-ID: <11133.c479823543@nixpkgs.nixlore.dev>
In-Reply-To: <11133@nixpkgs.nixlore.dev>
References: <11133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11133#issuecomment-479823543
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into the same issue, a Python script got patchShebang'd to point to the python2.7 wrapper. On Darwin and Solaris, shebang cannot point to a script.

On top of that, using custom shebangs adds changes to otherwise completely unchanged scripts, and it makes the store deduplication work less well.

How about making a `__nixExec` binary that knows about the nix store, and a shebang like `#!/usr/bin/env __nixExec configName [...args]` would make it search for `/nix/store/package-where-real-scriptfile-is/.nixExec-configName` to set the path and so on, and it also reads the first line of the script to get all the arguments so we're not limited to the 128 chars of Linux?

Then
* shebang points to an executable so it works on Darwin
* we have unlimited arguments
* it will properly fail if `__nixExec` doesn't exist
* `__nixExec` can do extra checks at runtime if needed, complaining about missing packages with the nix-store command to run etc
* script content will stay mostly unchanged between versions and give slightly better deduplication rates
