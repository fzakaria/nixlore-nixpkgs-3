From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix cross compilation build failure
Date: Sat, 11 Jan 2020 13:29:31 +0000
Message-ID: <76972.c573317077@nixpkgs.nixlore.dev>
In-Reply-To: <76972@nixpkgs.nixlore.dev>
References: <76972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76972#issuecomment-573317077
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change fixes the symptoms, but I'm really not sure of the cause

I assume that this is due to the fact that we still have glibc 2.27 which was released >2 years ago (current version is 2.30) and it's just not "compatible" with newer compilers (the glibc 2.30 update is currently worked on in #66528).

> Why is the gcc 8 warning only showing up now?

Just a wild guess, but perhaps nobody noticed? (it seems to occur only when cross-compiling and we had gcc7 by default for a long time).
