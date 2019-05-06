From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Mon, 06 May 2019 21:06:59 +0000
Message-ID: <24844.c489776899@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-489776899
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this then we could also try disabling the directory-existence check and caching. Because once we're not checking machine directories, almost all candidate library directories do exist (because of `RUNPATH` stripping for example), so doing the stat calls and maintaining the cache is probably costlier than just checking for the library in all candidate directories.
