From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: use environment variable for script name
Date: Fri, 19 May 2017 11:25:40 +0000
Message-ID: <24525.c302678172@nixpkgs.nixlore.dev>
In-Reply-To: <24525@nixpkgs.nixlore.dev>
References: <24525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24525#issuecomment-302678172
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, `suffix` is a good idea. We still need to fall back to patched argv0 in case one uses `patchPythonScript` directly (I think we have several cases of this).

I can try to prepare the patch next week if you won't make it first.
