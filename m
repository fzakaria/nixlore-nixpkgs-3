From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cargo has incorrect hash
Date: Wed, 31 Aug 2016 20:53:47 +0000
Message-ID: <18102.c243898014@nixpkgs.nixlore.dev>
In-Reply-To: <18102@nixpkgs.nixlore.dev>
References: <18102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18102#issuecomment-243898014
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra `fetchCargo` uses `git` internally and replicates some steps used by `nix-prefetch-git`. I agree that we should get rid of the git usage there. I hope I can find some time to get in touch with the cargo-registry guys to work on this. Most crates are on Github - there we can just fetch the necessary ref via http.
