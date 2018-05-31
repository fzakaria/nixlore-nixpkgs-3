From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make netrc actually useful
Date: Thu, 31 May 2018 18:46:37 +0000
Message-ID: <41000.c393636822@nixpkgs.nixlore.dev>
In-Reply-To: <41000@nixpkgs.nixlore.dev>
References: <41000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41000#issuecomment-393636822
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer There were still some kinks that had to be worked out, but currently #41147 replaces fetchurl with the `builtin:fetchurl`. It still falls back to the curl-based fetchurl when needed. Quite a few derivations use mirrors, so from what I saw about 60% of the fetches are using the new method.

Could you give your opinion on the PR and whether or not it is the right direction to go?
