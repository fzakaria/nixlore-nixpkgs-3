From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchzip did not check change in url
Date: Tue, 17 Apr 2018 00:31:27 +0000
Message-ID: <38984.c381791771@nixpkgs.nixlore.dev>
In-Reply-To: <38984@nixpkgs.nixlore.dev>
References: <38984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38984#issuecomment-381791771
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `fetchzip` expects the checksum of the archive's contents, not the archive itself. You might want `nix-prefetch-url -A visualvm.src` or some variation thereof, it should Just Work, regardless of fetcher.
