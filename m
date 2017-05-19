From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: use environment variable for script name
Date: Fri, 19 May 2017 10:42:30 +0000
Message-ID: <24525.c302670745@nixpkgs.nixlore.dev>
In-Reply-To: <24525@nixpkgs.nixlore.dev>
References: <24525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24525#issuecomment-302670745
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar exactly. We can then guarantee that it will call exactly the path we want it to call. 

Of course the issue remains that nested wrappers will each use `set` so we either have to find a way to merge or update wrappers, or, we use `prefix` or `suffix` instead of `set` and pick the last or first item from the list.
