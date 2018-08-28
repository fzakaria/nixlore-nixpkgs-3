From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 22:39:27 +0000
Message-ID: <45717.c416763616@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416763616
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg as to just removing `targetPlatform`, I am highly sympathetic, but the alternative of referring to `targetPackages.hostPlatform` is just as bad, because we would like each bootstrapping stage to only depend on the previous stage as much as possible. My preferred long-shot is just to make all the compilers multi target :D.
