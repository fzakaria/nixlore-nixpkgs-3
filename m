From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node-gyp requires python(2) to be installed
Date: Tue, 07 Apr 2020 12:38:58 +0000
Message-ID: <78205.c610362149@nixpkgs.nixlore.dev>
In-Reply-To: <78205@nixpkgs.nixlore.dev>
References: <78205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78205#issuecomment-610362149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fctorial node js doesn't enforce you to have python installed in order to perform most of what it can do (see [this](https://stackoverflow.com/questions/23709739/why-does-node-js-need-python)) . I think this behavior is justified. You should add a python package to that `nix-shell` environment if you want to perform `piface` related stuff. 

As for the python2/3 issue in node-gyp, Currently only the most latest version of nodejs (13_x) can work with python2 as well as python3. As part of the migration to python3 in nodejs 13_x that supports it, see https://github.com/NixOS/nixpkgs/pull/84599 .
