From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] budgie-desktop: init at 10.2.2
Date: Fri, 15 Jan 2016 10:35:31 +0000
Message-ID: <12150.c171929219@nixpkgs.nixlore.dev>
In-Reply-To: <12150@nixpkgs.nixlore.dev>
References: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150#issuecomment-171929219
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, but the submodule is fixed to a commit hash, what causes the hash changes? And what alternatives are there, ask upstream for proper release tarballs? (I looked over #8567, but couldn't find an explanation - it makes sense for `leaveDotGit`, but why is `deepClone` affected?)

The panel menu probably depends on `environment.pathsToLink = [ "/share" ]` to discover the desktop files.
