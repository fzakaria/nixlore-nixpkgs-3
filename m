From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundler from bundlerEnv.wrappedRuby fails with uninitialized constant Bundler::FeatureFlag
Date: Sat, 15 Feb 2020 14:33:52 +0000
Message-ID: <78242.c586596008@nixpkgs.nixlore.dev>
In-Reply-To: <78242@nixpkgs.nixlore.dev>
References: <78242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78242#issuecomment-586596008
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First digging:

The latest version of bundler is 2.1.4 and we are shipping 1.17.3: https://rubygems.org/gems/bundler.
It looks like the FeatureFlag was first introduced in v1.14.0 so it should at least exist: https://github.com/rubygems/bundler/commit/4a787997c6fb9b520251cd10ce0f2bda4e1c0e64#diff-1ae3342249cf56a91d8859833ca08947
