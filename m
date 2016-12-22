From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv setup: disallow references to the build directory
Date: Thu, 22 Dec 2016 18:48:37 +0000
Message-ID: <21287.c268864543@nixpkgs.nixlore.dev>
In-Reply-To: <21287@nixpkgs.nixlore.dev>
References: <21287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21287#issuecomment-268864543
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble parsing the variable name `noErrorBuildTop`. (E.g. what is a "build top", what is an "error build top" and why is that thing negated?) Shouldn't that be something like `allowBuildDirReferences`?

Also, this functionality would be better to handle in Nix itself, which scans the outputs anyway. Now we're doing twice the I/O.
