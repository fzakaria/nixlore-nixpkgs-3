From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add discourse package & nixos module
Date: Sat, 06 Jul 2019 11:14:24 +0000
Message-ID: <59981.c508917756@nixpkgs.nixlore.dev>
In-Reply-To: <59981@nixpkgs.nixlore.dev>
References: <59981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59981#issuecomment-508917756
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time trying to finish this PR but am currently blocked on building mini_racer.

mini_racer depends on the libv8 gem to get the source code. the libv8 gem downloads the source at build time so we inject our own version of v8 which doesn't match the one libv8 wants to provide. This results in mini_racer not getting the right v8 API and failing at compilation time.

A side-note is that v8 has a custom method of fetching dependencies. They use a tool called "depot_tools" which is a git repo, with zero releases, that contains a bunch of python and bash scripts to do v8 development.

I contacted the libv8 guys to ask them if they could bundle the source code with their gem release as a way to side-step the depot_tools: https://github.com/cowboyd/libv8/issues/279
