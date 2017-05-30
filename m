From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.future: 0.15.2 -> 0.16.0
Date: Tue, 30 May 2017 10:29:38 +0000
Message-ID: <26220.r40907759@nixpkgs.nixlore.dev>
In-Reply-To: <26220@nixpkgs.nixlore.dev>
References: <26220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26220#pullrequestreview-40907759
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Please note, that this is my first contribution besides a simple version bump. I do not really understand what I've done, I just changed things until my package compiled (and worked).

You've made a good start.   Just these two edits and then it should be ok to go in. Before, we called the function `buildPythonPackage` with a set of arguments directly in `python-packages.nix`. Now, we moved that expression to a separate file. That file is a function, returning our derivation. So, we call a function with a set of arguments and that function calls `buildPythonPackage` with a set of arguments.
