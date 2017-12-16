From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: 1.8.0 -> 1.9.0.273, new tools!
Date: Sat, 16 Dec 2017 01:35:25 +0000
Message-ID: <32695.c352150739@nixpkgs.nixlore.dev>
In-Reply-To: <32695@nixpkgs.nixlore.dev>
References: <32695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32695#issuecomment-352150739
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ended up concluding that the existing maven support in nix wasn't quite ready for primetime, and that `mvn dependency:go-offline` was incomplete.  So I took a similar approach of first running the build outside of nix and then capturing the state of the local repo.  However in my approach that bootstrapping build is done once outside of the nix expression and produces a declarative description of what's needed.  See https://github.com/NixOS/nixpkgs/issues/19741#issuecomment-346225816 and following for details.
