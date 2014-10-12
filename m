From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: add plugins
Date: Sun, 12 Oct 2014 16:06:11 +0000
Message-ID: <4499.c58806790@nixpkgs.nixlore.dev>
In-Reply-To: <4499@nixpkgs.nixlore.dev>
References: <4499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4499#issuecomment-58806790
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only do git hashes not increment like normal version numbers, they may also begin with a non-digit  character, causing nix-env to not see it as a version number at all (instead it becomes a part of the package name, in the eyes of nix-env). When you try to install such a package it will cause a conflict with the older package. Really bad usability :-)
