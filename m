From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Mon, 06 Apr 2020 13:27:54 +0000
Message-ID: <81442.c609794191@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-609794191
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, the bin stubs are still broken... setting `GEM_HOME` before calling the bin stub works, but not setting the variable before requiring bundler, I assume it's read once when rubygems is required on ruby startup and not afterwards... meaning we need to have a wrapper for our wrapper or disable rubygems in the shebang, which won't work cross-platform.

Will work on a fix.
