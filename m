From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atom: 0.187.0 -> 1.0.0
Date: Sat, 20 Jun 2015 00:33:59 +0000
Message-ID: <8421.c113686510@nixpkgs.nixlore.dev>
In-Reply-To: <8421@nixpkgs.nixlore.dev>
References: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421#issuecomment-113686510
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unsure of why this failed.  I'm new to reading the output of TravisCI and it's not obvious in all of that output what went wrong.

Before committing, I did my test against version e1af50c which is what nixos-version reported as my local version, as I use the unstable channel.  Atom installed and ran with no problems.  It was after this that I rebased my commit on master and then pushed and did my PR.

After this failed TravisCI build, I added hydra to my local binary and trusted caches and tried to install using my local nixpkgs against master with this commit added.  After an hour or so of building various dependencies, it finished building with no errors and I could run Atom without issue.  I saved the output by running the install like this:

`nix-env -i atom -f ~/Projects/nixpkgs/ 2>&1 | tee ~/update-atom-build.out`

What can I do to help debug and fix this?  I am Nafai on #nixos, and am usually lurking.
