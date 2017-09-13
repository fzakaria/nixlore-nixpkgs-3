From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 18:46:01 +0000
Message-ID: <29295.c329260877@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329260877
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good!

You can make a gitolite.rc file in the Nix store like this:
```
with import <nixpkgs> {};

runCommand "gitolite.rc" {}
  ''
    export HOME=gitolite-home
    mkdir -p gitolite-home/.gitolite/logs
    ${gitolite}/bin/gitolite print-default-rc > "$out"

    cat << EOF >> "$out"

    # extraGitoliteRc stuff
    EOF
  ''
```
If gitolite works with .gitolite.rc being a symlink to this nix store file, I think that's preferable. It gives a much stronger signal that the file is managed declaratively.
