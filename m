From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a common mkOverride for python
Date: Mon, 11 Mar 2019 12:30:14 +0000
Message-ID: <57124.c471519682@nixpkgs.nixlore.dev>
In-Reply-To: <57124@nixpkgs.nixlore.dev>
References: <57124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57124#issuecomment-471519682
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case this was mostly useful for downgrades because nixpkgs keeps only a single version of everything. I used it in a package that pulls in a lot of old dependencies. Just changing the version *does* seem to be sufficient for most things, but as always you have to look at what that version of your package wants if you expect it to behave reasonably.

Minor sidenote: for a lot of downgrades you can look at the package's history in nixpkgs to see what worked. I suppose I should look into trying a simple fetch + callpackage combo for old commits, hmm.
