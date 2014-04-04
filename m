From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Fri, 04 Apr 2014 14:46:54 +0000
Message-ID: <2115.c39572593@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-39572593
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes a preFixupPhase for librsvg and gdk-pixbuf should be cleaner. However I should still check for $out to be a directory I guess. I think it's more correct to check whether $out is a directory rather than creating a /tmp/dir, because $out in general does not necessarily have to be a directory, so it would be broken anyway. Let's say a derivation needs gdk-pixbuf to create an $out file with some kind of contents, that's still broken.
