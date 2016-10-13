From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 13 Oct 2016 12:24:21 +0000
Message-ID: <16540.c253498136@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-253498136
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah xcbuild looks really promising.

One thing I just found though is this:
```
~/Projects/nixpkgs $ /nix/store/*xcbuild*/bin/plutil -help
usage: plutil -<command> [options] <files>

commands:
  -lint (default)
  -help (this message)
  -p
  -convert <format>
  -insert <key> <value>
  -replace <key> <value>
  -remove <key>
  -extract <key> <format>

values:
  -bool <YES|NO>
  -integer <number>
  -float <number>
  -string <utf8>
  -data <base64>
  -date <iso8601>
  -xml <plist>
  -json <json> (not yet implemented)

formats:
  xml1
  binary1
  openstep1
  json (not yet implemented)
```
It looks like json isn't implemented yet.
