From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: bash needs to be in buildInputs
Date: Sun, 17 Dec 2017 01:37:49 +0000
Message-ID: <32616.c352225013@nixpkgs.nixlore.dev>
In-Reply-To: <32616@nixpkgs.nixlore.dev>
References: <32616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32616#issuecomment-352225013
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it turns out c69d90b88867b0d8ebcf526ce02f9b33763 actually fixes the issue I was having, and I must've stomped on that change when merging into my fork somehow. Sorry for the mistake.

And I misspoke before, it's not that `${bash}/bin/bash` won't be present, but without c69d90b88867b0d8ebcf526ce02f9b33763, `${customBash}` is missing from the output's runtime closure.
