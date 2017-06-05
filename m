From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.systemd: 231 -> 233
Date: Mon, 05 Jun 2017 04:04:57 +0000
Message-ID: <26386.c306098614@nixpkgs.nixlore.dev>
In-Reply-To: <26386@nixpkgs.nixlore.dev>
References: <26386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26386#issuecomment-306098614
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, it looks like travis fails on the tests, and upon further investigation, I've realized that certain tests will only run correctly on a machine with systemd already on it. (e.g. one test needs the /etc/machine-id file)

It would be nice to preserve the ability to build this derivation on a non-systemd machine which could then be deployed to a systemd machine. Since I don't know of a nice way to check for that at build-time, I've updated the commit to just disable tests for now. Let me know if you have another suggestion.
