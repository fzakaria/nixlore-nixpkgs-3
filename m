From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Sat, 05 Apr 2014 16:43:43 +0000
Message-ID: <1455.c39643573@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-39643573
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, it's been solved by letting packages ship their own cache (automatized by the glib setup hook), then add the directory to XDG_DATA_DIRS. It works here because the cache is not needed to be centralized. Also it's not something the user wants to tweak I think, a package depends upon gschemas of another package and it's known at compile time for the cases I know of.
The package will has to wrap binaries though.
