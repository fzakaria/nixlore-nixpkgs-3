From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Tue, 07 Aug 2018 15:34:13 +0000
Message-ID: <44516.c411099885@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-411099885
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You said it yourself; it isn't used on things people want to install anyways. `propagatedBuildInputs`, rightly used, is basically only for libraries that rely on other libraries. It wouldn't be used by things people install anyways, even if it weren't for multiple outputs.

OTOH, if you manually install a `dev` output, I don't see why you shouldn't get the propagated deps too. Otherwise, the headers are useless.
