From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Metasploit Update -- 3.3.1 -> 4.12.5
Date: Wed, 15 Jun 2016 21:10:46 +0000
Message-ID: <16256.c226321290@nixpkgs.nixlore.dev>
In-Reply-To: <16256@nixpkgs.nixlore.dev>
References: <16256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16256#issuecomment-226321290
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the install process is trying to fetch from rubygems directly. Try using bundix and the bundlerEnv to pre-fetch those dependencies instead as it's going to break in the sandboxing.

```
fatal: Not a git repository (or any of the parent directories): .git
Fetching source index from https://rubygems.org/
Retrying fetcher due to error (2/4): Bundler::HTTPError Could not fetch specs from https://rubygems.org/
Retrying fetcher due to error (3/4): Bundler::HTTPError Could not fetch specs from https://rubygems.org/
Retrying fetcher due to error (4/4): Bundler::HTTPError Could not fetch specs from https://rubygems.org/
Could not fetch specs from https://rubygems.org/
```
