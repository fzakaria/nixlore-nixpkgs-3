From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Sun, 24 Jun 2018 21:31:04 +0000
Message-ID: <41414.c399789103@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399789103
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash script seems to be failing at https://github.com/NixOS/nixpkgs/blob/bbe8321a29a2a091c955ff7be49e4d67de4bdf7e/pkgs/build-support/fetchgit/nix-prefetch-git#L192
The name and dir variable are set to empty strings, causing the script to execute 
`git config --get .url` which fails.
