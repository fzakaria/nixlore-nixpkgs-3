From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document usage of profiles
Date: Mon, 23 Jul 2018 01:03:43 +0000
Message-ID: <43674.c406911829@nixpkgs.nixlore.dev>
In-Reply-To: <43674@nixpkgs.nixlore.dev>
References: <43674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43674#issuecomment-406911829
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some layers to NixOS that should only depend in one direction. Profiles are supposed to be collection of modules. The order of things goes something like this:

Profiles -> Modules -> Packages

If your module depends on a profile, the profile should probably be moved to a module. In the same way if your package depends on a module, the module should probably be moved to a package.
