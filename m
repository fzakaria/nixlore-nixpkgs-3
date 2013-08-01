From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Thu, 01 Aug 2013 11:27:50 +0000
Message-ID: <792.c21930233@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-21930233
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that buildPythonPackage uses recursivePthLoader (I didn't know about that earlier). I don't want to introduce impurities in the _builders_, only interactive python "shells". To see if my PYTHON<VERSION>PATH exports from /etc/profile (in my local nixos tree) would introduce impurities, I did this:

  # Add preConfigure = "false" to demjson expression
  nix-build -A pythonPackages.demjson -K
  # grep for PYTHON..PATH in /tmp/nix-build-python2.7-demjson-1.6.drv-0/env-vars

Turns out that there are no PYTHON..PATH environment variables there (only PYTHONPATH). This is good, because /etc/profile is for interactive shells and if it was sourced by the builders we'd have lots of impurities through the environment variables that are exported there.

I cannot think of a single example of where this PR (+ exporting PYTHON<VERSION>PATH in /etc/profile) would cause _unwanted_ impurities. But if I've missed a possible bug scenario, please tell me.
