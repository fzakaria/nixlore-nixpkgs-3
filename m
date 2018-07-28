From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-derivation: install all outputs
Date: Sat, 28 Jul 2018 21:47:42 +0000
Message-ID: <44168.c408636804@nixpkgs.nixlore.dev>
In-Reply-To: <44168@nixpkgs.nixlore.dev>
References: <44168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44168#issuecomment-408636804
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't systemPackages use pathsToLink though? 

It uses `buildEnv` does respect `outputsToInstall`.

> I'd bet there is some increase in size but not a huge amount.

No, it's going to be hundreds of megs if some package's `.dev` pulls in GCC or glibc headers et al.

> I want to make sure we can still provide good support for the imperative package installation style,

For development nearly nothing currently supports that since setup hooks won't be run. And most likely isn't going to be fixed without a major redesign.
