From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Mon, 20 Jan 2020 22:44:43 +0000
Message-ID: <49413.c576451863@nixpkgs.nixlore.dev>
In-Reply-To: <49413@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#issuecomment-576451863
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuilds are due to mirakurun being a npm package. npm packages are managed centrally in `pkgs/development/node-packages/node-packages-v10.json`, which is used to generate nix expressions automatically using node2nix. Since changes to `node-packages-v10.json` triggers updates for all packages listed in the file, rebuilds are unavoidable.
