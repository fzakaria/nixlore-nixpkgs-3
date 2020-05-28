From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Thu, 28 May 2020 11:58:54 +0000
Message-ID: <88213.c635294768@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-635294768
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the RUNPATH should not be there in the first place or if it should be stripped to empty and then removed. As far as I can see, setting an empty RUNPATH using `patchelf` or shrinking unnecessary entries does not remove the entry itself, only `--remove-rpath` does.

What I don't know yet is when this worked the last time (if ever?) and what changed since then.
