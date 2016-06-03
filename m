From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: remove node packages
Date: Fri, 03 Jun 2016 18:19:23 +0000
Message-ID: <14532.c223654260@nixpkgs.nixlore.dev>
In-Reply-To: <14532@nixpkgs.nixlore.dev>
References: <14532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14532#issuecomment-223654260
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to give another alternative, what I've done for my applications is generate `npm-shrinkwrap.json`, create a builder that runs `npm install` with the `npm-shrinkwrap.json`, remove varying files/options that `npm install` creates and `sha256` the entirety of the resulting `node_modules`.

An implementation of the builder I'm using can be found here: https://gist.github.com/bobvanderlinden/4d02b7fdc6f3c52eda188f95667e3915

The downside is that this only works for dependencies without compiled binaries, as the resulting `node_modules` must always be exactly the same. Won't work for all purposes, but did for my projects.
