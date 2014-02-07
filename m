From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 27 and nss 3.15.4
Date: Fri, 07 Feb 2014 08:29:37 +0000
Message-ID: <1699.c34417404@nixpkgs.nixlore.dev>
In-Reply-To: <1699@nixpkgs.nixlore.dev>
References: <1699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1699#issuecomment-34417404
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm behind that commit.

As far as I can tell, the mozilla header file that gnash imports now uses nullptr, where previously it used some other thing that was declared locally.  I tried adding "#define nullptr NULL" at the start of the gnash source file that imports that mozilla file, but for some reason it still says nullptr isn't declared.  Now I'm trying #import &lt;cpp/nullptr.h>... not sure what else to do.
