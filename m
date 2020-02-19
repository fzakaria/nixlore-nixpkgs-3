From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Don't create /nix/var/nix/{gcroots,per-user}/per-user with 1777 permission
Date: Wed, 19 Feb 2020 17:17:23 +0000
Message-ID: <70874.c588336585@nixpkgs.nixlore.dev>
In-Reply-To: <70874@nixpkgs.nixlore.dev>
References: <70874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70874#issuecomment-588336585
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tools have started depending on this behavior. They also expect these directories to be there and user-writable.

For example:
- home-manager: https://github.com/rycee/home-manager/#installation
- lorri: https://github.com/target/lorri/blob/7ab1e295c5bf2ac767c124e1b5cca433f1c9c151/src/project/roots.rs#L115-L119

even if we cannot create the directories, they need to be there and user-writable for all existing users.
