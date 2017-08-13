From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 21:51:00 +0000
Message-ID: <28228.c322069779@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322069779
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I admit that I can't think of a good reason to have both `overlays.nix` and an `overlays` directory.

So the proposed logic would look like this:
- First, `<nixpkgs-overlays>` if it exists, is used. The path can be either a file or a directory.
- Then we look to see if `overlays.nix` or `overlays` exists. If both do then it's an error. If exactly one exists, then it is used.

Does that look right?
