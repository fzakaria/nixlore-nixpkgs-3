From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Mon, 09 Apr 2018 19:12:39 +0000
Message-ID: <38639.c379861912@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-379861912
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 err wouldn't that be the other way around? The allowing broken shouldn't add extra libseccomp deps on Darwin, right? The idea would be to make a lot more things `meta.platforms = lib.platforms.unix` or whatever *except* for things like `libseccomp`, then builds that fail get the new `meta.knownBad` or whatever we want to call it.
