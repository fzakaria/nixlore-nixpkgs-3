From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User environment not updating to system binaries/libraries (persistent)
Date: Sat, 05 May 2018 17:43:14 +0000
Message-ID: <39955.c386822875@nixpkgs.nixlore.dev>
In-Reply-To: <39955@nixpkgs.nixlore.dev>
References: <39955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39955#issuecomment-386822875
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, if I build as root (through `su`, not `sudo`) it builds.
I believe this is a problem with the user directory in `/run` not updating system libraries and binaries.
I believe this is strongly related to #37133 (which funnily enough just became a problem again)
