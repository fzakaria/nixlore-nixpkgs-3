From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-wrapper.sh should fail if unknown option is given
Date: Sun, 06 Mar 2016 12:39:09 +0000
Message-ID: <3277.c192884200@nixpkgs.nixlore.dev>
In-Reply-To: <3277@nixpkgs.nixlore.dev>
References: <3277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3277#issuecomment-192884200
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ack
``` nix
with import <nixpkgs> {};

runCommand "foo" { buildInputs = [makeWrapper]; } ''
    touch $out
    wrapProgram $out --asdf bar
  ''
```
