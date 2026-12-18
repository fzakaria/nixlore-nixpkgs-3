From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskopen: add ember5222 to maintainers
Date: Fri, 18 Dec 2026 21:07:30 +0000
Message-ID: <598406.c7853385471@nixpkgs.nixlore.dev>
In-Reply-To: <598406@nixpkgs.nixlore.dev>
References: <598406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598406#issuecomment-7853385471
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218210730._wnQhFg7uWEVKsyfc1gjQOviw_DF6bNvib_x-R7Isgg@z>

Hello @ember5222 , I got the package to work. There is an untagged `2.0.4` version that remove the libpcre dependency : https://github.com/jschlatow/taskopen/blob/24a49a369bdfb6cb13fa8e9f288ff4b15a3b01f3/NEWS#L3

Here is the diff : https://github.com/locnide/nixpkgs/commit/8563d6c2a111482d76624c51ee25187549ec5c02

---

However, taskopen now has a dependency and need a lockfile for `buildNimPackage`.
I had to fix the dependencies to specific commits for `nim_lk` to work, see https://github.com/jschlatow/taskopen/commit/77885d776d00858ad8791b30aabdf859253a00d5
Otherwise, it would create the lockfile with an old version of `regex` (`0.8.0`. It doesn’t even conform to the requirement declaration that requires `regex >= 0.19.0`), I don’t know why.

~~Since i’m no longer using the makefile, there are also scripts missing (`addnote`, `editnote`, …), and [other things](https://github.com/jschlatow/taskopen/blob/24a49a369bdfb6cb13fa8e9f288ff4b15a3b01f3/Makefile#L41-L53)~~ **edit** added them
