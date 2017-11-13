From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Stdenv setup: Process dependencies before dependents
Date: Mon, 13 Nov 2017 08:27:57 +0000
Message-ID: <31414.c343846283@nixpkgs.nixlore.dev>
In-Reply-To: <31414@nixpkgs.nixlore.dev>
References: <31414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31414#issuecomment-343846283
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I did two things which should hopefully fix the previous problems:

1. Default dependencies are processed first, so they are still lower priority. This should fix the Darwin problem as it will effectively put libc before just about any other library.

2. Setup hooks are (painstakingly!) edited to ensure the current package supersedes any previously-processed one.
