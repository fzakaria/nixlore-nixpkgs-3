From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: remove gpg symlink
Date: Fri, 12 Apr 2019 16:06:58 +0000
Message-ID: <57946.c482631393@nixpkgs.nixlore.dev>
In-Reply-To: <57946@nixpkgs.nixlore.dev>
References: <57946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57946#issuecomment-482631393
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under #59361 I can't reproduce #57986 either. I would be very surprised if the two failures aren't related.

The process in which the check runs is very similar to the one you create with your `nix-shell`. With the right buildInputs, the dependencies are propagated and tomb has access to everything it needs, even if you just run it in `nix-shell --pure -p tomb`. If `nix-shell --pure -p bash tomb --command "bash -c 'tomb -h'"` doesn't work, that's a fair reason to assume tomb wasn't packaged properly.
