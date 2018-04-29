From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Sun, 29 Apr 2018 23:59:31 +0000
Message-ID: <39308.c385291844@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-385291844
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/darlinghq/darling/issues/379 for this. Although it would be nice if we could figure out how to normalize it within Nix.

@copumpkin I wonder if it would be useful to have Nix just remove the case conflicts automatically. This could break some things but even Linux users will occasionally have to work on case insensitive file systems. From what I see case sensitive files are fairly rare in Nix anyway. The current "hash" mismatch is at the very least a confusing error message.
