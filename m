From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS python tests intermittently fail with Fatal Python error
Date: Sat, 09 May 2020 15:56:36 +0000
Message-ID: <86889.c626196663@nixpkgs.nixlore.dev>
In-Reply-To: <86889@nixpkgs.nixlore.dev>
References: <86889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86889#issuecomment-626196663
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in https://github.com/NixOS/nixpkgs/pull/86486#issuecomment-626163102, our method of writing to stderr isn't thread-safe. I gave moving all this to the native python `logging` module, which should be threadsafe in my [`wip-test-driver-logging` branch](https://github.com/flokli/nixpkgs/commit/wip-test-driver-logging).
