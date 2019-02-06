From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Wed, 06 Feb 2019 18:03:11 +0000
Message-ID: <55071.c461124115@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-461124115
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's strange. `git gui` does work here. Do you have `gitk` (which I think is the binary `git gui` actually calls)? Is there a possibility that you've accidentally turned off `guiSupport` in your config? https://github.com/NixOS/nixpkgs/blob/2d381653e280c9b4907620b7dfa5e036edd143b7/pkgs/applications/version-management/git-and-tools/default.nix#L44

Here's a list of the `gitFull`'s bin on my system:
```
❯ ls $(nix path-info nixpkgs.gitFull)/bin
git                       git-credential-netrc  git-http-backend  git-receive-pack  git-upload-archive
git-credential-libsecret  git-cvsserver         gitk              git-shell         git-upload-pack
