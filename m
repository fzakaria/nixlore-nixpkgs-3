From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 18:02:31 +0000
Message-ID: <30434.c337316493@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337316493
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp This derivation should work for you. If it doesn't, that means your sandbox doesn't include `/bin/sh` (which it should). To fix that you need to add `build-sandbox-paths = /bin/sh ....` to your Nix configuration, where `...` are libraries which are needed by your sh. You can find them out by running `ldd /bin/sh` -- all those should be added to the option, separated by spaces.
