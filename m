From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Names of Language Specific Packages (such as nodePackages)
Date: Wed, 25 Oct 2017 07:41:37 +0000
Message-ID: <30785.c339243157@nixpkgs.nixlore.dev>
In-Reply-To: <30785@nixpkgs.nixlore.dev>
References: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785#issuecomment-339243157
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This allows the package to be uninstalled by name `nix-env -e node-js-beautify`. But if we can auto-assign names for uninstalling, couldn't we also auto-assign namespaced names for installation? Is the problem of name collision different when installing vs uninstalling?

It's not just a problem of namespace collision (although the problem 
_is_ different: name collisions between different package set versions
are much more likely across Nixpkgs as a whole, than across installed
packages for a single user).

It is a problem of search by name already being too slow (it require 
walking the entire package set, touching most of Nixpkgs source files),
number of variations of pythonPackages being enough to make the entire
thing completely unbearable, and lack of support for removing packages
from the environment by attribute path.
