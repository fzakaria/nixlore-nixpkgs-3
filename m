From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchdarcs fetches into a fixed build directory
Date: Tue, 13 Sep 2016 07:26:17 +0000
Message-ID: <18528.c246597847@nixpkgs.nixlore.dev>
In-Reply-To: <18528@nixpkgs.nixlore.dev>
References: <18528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18528#issuecomment-246597847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reported this because… it actually hit me!
I tried the pijul derivation some time ago, and then started writing a package for another project. `fetchdarcs` kept fetching the sources for pijul. I should add that that other project is not packaged in Nix, it's just installed locally with nix-env.
`fetchgit` uses a hack to turn a URL into a `$out`.
