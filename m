From: "rdnetto4" <rdnetto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.12.0 -> 0.13.0
Date: Mon, 14 May 2018 01:23:49 +0000
Message-ID: <40205.c388672120@nixpkgs.nixlore.dev>
In-Reply-To: <40205@nixpkgs.nixlore.dev>
References: <40205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40205#issuecomment-388672120
X-GitHub-Login: rdnetto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that bumping Bazel requires us to bump Tensorflow (currently 1.5.0), since the new Bazel no longer tolerates certain warnings. There are two potential versions we could update to (1.7.1 and 1.8.0 - for some reason 1.7.1 was released after 1.8.0), both of which are currently failing to build for different reasons. I'm going to try and get 1.7.1 working as it looks like it might just be missing a dependency, but progress will be slow due to the one hour build time.

I suspect I'm not running into the coreutils problem in #40424 because I'm not under NixOS - will try and get it working for my setup first before trying to merge them.
