From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on GHC cross compiler for armv7a-android-prebuilt
Date: Sat, 23 Jun 2018 02:13:54 +0000
Message-ID: <42333.c399623060@nixpkgs.nixlore.dev>
In-Reply-To: <42333@nixpkgs.nixlore.dev>
References: <42333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42333#issuecomment-399623060
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I was able to fix this by disabling the setup hook for libiconv. It's very weird that adding ```-liconv``` would break things so badly but I guess it does. Our compatibility hooks seem to have broken this unfortunately.

I've opened https://github.com/NixOS/nixpkgs/pull/42411 to make it possible to disable added libraries manually for things like GHC that want to manage iconv themselves.
