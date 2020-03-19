From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] openssl: 1.1.1d -> 1.1.1e
Date: Thu, 19 Mar 2020 09:23:03 +0000
Message-ID: <82791.c601074691@nixpkgs.nixlore.dev>
In-Reply-To: <82791@nixpkgs.nixlore.dev>
References: <82791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82791#issuecomment-601074691
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing in #82928. The 1.1.1e changelog contains the following entry:

> Properly detect EOF while reading in libssl. Previously if we hit an EOF while reading in libssl then we would report an error back to the application (SSL_ERROR_SYSCALL) but errno would be 0. We now add an error to the stack (which means we instead return SSL_ERROR_SSL) and therefore give a hint as to what went wrong.

Which causes the issue. The changelog for this release is rather long, so I think patching the CVE is safer overall.
