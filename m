From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: darwin compatibility
Date: Sun, 13 Mar 2016 00:34:09 +0000
Message-ID: <13869.c195839031@nixpkgs.nixlore.dev>
In-Reply-To: <13869@nixpkgs.nixlore.dev>
References: <13869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13869#issuecomment-195839031
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back and forth on this several times, and still don't have strong feelings. The problem I had with the `sed` call is that it might bump into similar text in surrounding comment lines, and this made me worry it might be misleadingly robust.

The above concern is really marginal, and I don't know if there's a reason to prefer one way or another. If you think `sed` is preferable (perhaps because it keeps more in Nix), then I'm fine with doing it that way, too.
