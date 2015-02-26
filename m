From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cassandra 2.0
Date: Thu, 26 Feb 2015 08:49:19 +0000
Message-ID: <6565.c76142026@nixpkgs.nixlore.dev>
In-Reply-To: <6565@nixpkgs.nixlore.dev>
References: <6565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6565#issuecomment-76142026
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please duplicate the stdenv.mkDerivation code for each of the versions? Two reasons:
1. Deciding which nix file to use based on a string is ugly, it would have been better to pass directly the imported file.
2. The day a cassandra version require some tweak in the build it will be painful.

So please just copy&paste, it will be fine.
