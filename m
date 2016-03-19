From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpv: add script infrastructure & convert script
Date: Sat, 19 Mar 2016 01:45:24 +0000
Message-ID: <14040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14040
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpv’s functionality can be modified with lua scripts, by specifying them
on the command line.
`scripts` is a list of lua files that are appended to the default mpv
invocation. We also provide a `mpvScripts` attrset with the available
scripts in the top namespace.

`convert` is one such script, that extends mpv with a simple but very
convenient on-the-fly cropping and converting feature.

Tested `nix-build -E 'with import ./. {}; mpv.override { scripts=[mpvScripts.convert]; }'`.

One discussion point before this is accepted is how the plugins should look like. This implementation makes `scripts` just a list of lua files, and `convert` is (by chance?!) such a file. The disadvantage of this approach is that plugins can only ever be one file.
Maybe it is advisable to have one more layer of indirection, so that `mpvScripts` still consists of direct “pluggable“ paths to the lua files, by appending the correct filename. But that shouldn’t be done in `all-packages.nix` …
There is also the mpv bug that `--script` only accepts files which end in `.lua` and silently (!) ignores anything else. Also silently ignored are: non-existing files, syntactically non-valid lua files, and probably also scripts exiting with an error. phew.

Another question is how to document these plugins. I’ve used `longDescription` for `convert` to give a very basic how-to. Once there are more plugins, we should look for a discoverable way of documenting them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14040
base-commit: 7e48d80b7d85bf6aa7e08b99fba6a12d877e8a60
