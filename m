From: "burke" <burke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solargraph: Document the original bundle, not the bundlerApp's:
Date: Tue, 31 Mar 2020 17:11:20 +0000
Message-ID: <83804.c606757600@nixpkgs.nixlore.dev>
In-Reply-To: <83804@nixpkgs.nixlore.dev>
References: <83804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83804#issuecomment-606757600
X-GitHub-Login: burke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, yes, it does explicitly require bundler, but only to use bits of it as a library; it doesn't explicitly run `Bundle.setup` or require `bundler/setup`. 

I've considered this too for my own `bundlerDevEnv` tooling: having the two paths by which ruby code can be read (symlinked and canonical) can often confuse ruby into double-loading files, and on top of that, creating the big bag of symlinks is a little expensive for large gemsets. It seems like a slam-dunk for `bundlerApp`—if not categorically, at least as an option.
