From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar: unpacks from remote if filename contains colon / --force-local should be default
Date: Sun, 10 Mar 2019 16:43:15 +0000
Message-ID: <44213.c471322284@nixpkgs.nixlore.dev>
In-Reply-To: <44213@nixpkgs.nixlore.dev>
References: <44213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44213#issuecomment-471322284
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the case of using it in stdenv (primarily during compilation): What is the benefit besides ease of mind? We are running in a sandbox already so the network "feature" should not be an issue there. I just grep'ed through nixpkgs again and we aren't using the `--force-local` flag anywhere so if someone runs without a sandbox this might be a valid issue.
