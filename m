From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom-shell: renamed to electron and updated 0.19.1 -> 0.28.2
Date: Sat, 20 Jun 2015 00:39:43 +0000
Message-ID: <8422.c113686961@nixpkgs.nixlore.dev>
In-Reply-To: <8422@nixpkgs.nixlore.dev>
References: <8422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8422#issuecomment-113686961
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems similar to with my PR #8421, so I'll comment similarly here:

I am unsure of why this failed.  I'm new to reading the output of TravisCI and it's not obvious in all of that output what went wrong.

Before committing, I did my test against version e1af50c which is what nixos-version reported as my local version, as I use the unstable channel.  Electron installed and ran with no problems.  It was after this that I rebased my commit on master and then pushed and did my PR.

After this failed TravisCI build, I added hydra to my local binary and trusted caches and tried to install using my local nixpkgs against master with this commit added.  After an hour or so of building various dependencies, it finished building with no errors and I could run Electron without issue.  I saved the output by running the install like this:

`nix-env -i electron -f ~/Projects/nixpkgs/ 2>&1 | tee ~/update-electron-build.out`

What can I do to help debug and fix this?  I am Nafai on #nixos, and am usually lurking.
