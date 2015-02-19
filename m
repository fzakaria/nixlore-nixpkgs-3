From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go build seems to operate entirely in its $out directory, preventing debugging
Date: Thu, 19 Feb 2015 21:08:27 +0000
Message-ID: <6462.c75136257@nixpkgs.nixlore.dev>
In-Reply-To: <6462@nixpkgs.nixlore.dev>
References: <6462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6462#issuecomment-75136257
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it would make sense to move everything to the tmpdir for building and at the end mv to $out. The fix should go in buildGoPackage.
