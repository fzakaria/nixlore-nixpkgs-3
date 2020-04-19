From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Sun, 19 Apr 2020 13:34:56 +0000
Message-ID: <73763.c616136197@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-616136197
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC the Firefox segfault is because it passes something to scudo free that was allocated with jemalloc or vice versa; I don't think there's going to be an easier fix than [implementing the replace-malloc API](https://searchfox.org/mozilla-central/rev/35f2245f17841db50820221f3838ec55744cccd1/memory/build/replace_malloc.h) in a separate library.
