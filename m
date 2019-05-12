From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Sun, 12 May 2019 15:59:20 +0000
Message-ID: <24844.c491607597@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491607597
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In essence this would be a library-specific `RUNPATH`:
- It would override any `RUNPATH` or `RPATH` for that `DT_NEEDED` entry.
- It would be consulted at the same point in the search sequence as `RUNPATH`.
- `LD_LIBRARY_PATH` would still work the same way.

I will try implementing this in glibc to evaluate the performance improvement. Anyway I think if we are to fix the performance problem we *will* end up having to make glibc changes, we shouldn't be dissuaded by this.
