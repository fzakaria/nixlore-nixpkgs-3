From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package recipes given wrong names
Date: Sat, 21 Jul 2018 14:22:44 +0000
Message-ID: <43893.c406799828@nixpkgs.nixlore.dev>
In-Reply-To: <43893@nixpkgs.nixlore.dev>
References: <43893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43893#issuecomment-406799828
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is caused by changes made recently to Emacs package names in Nixpkgs. Nix is very conservative about what characters are allowed in store filenames, while Emacs is very liberal in what characters are allowed in package names. Recently, package-build has become much more conservative about verifying package recipes. When I updated the Emacs packages recently, I was not careful enough about renaming the recipes.
