From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size: go applications depend on go compiler
Date: Sun, 25 Dec 2016 19:12:36 +0000
Message-ID: <21397.c269134136@nixpkgs.nixlore.dev>
In-Reply-To: <21397@nixpkgs.nixlore.dev>
References: <21397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21397#issuecomment-269134136
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't happen with `fzf` for instance:
````
/nix/store/7ddxv1k0r8cpsg39rayfj2pslbabwgyn-fzf-0.15.9-bin
+---/nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24
|   +---/nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24 [...]
+---/nix/store/aacmjq0zmkcwchaxz7zs5lnh176jv9qf-tzdata-2016f
+---/nix/store/hs9zk8bc1w6hc8s8k7hyl5p0sx02l25w-bash-4.3-p46
|   +---/nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24 [...]
|   +---/nix/store/hs9zk8bc1w6hc8s8k7hyl5p0sx02l25w-bash-4.3-p46 [...]
+---/nix/store/n50qwzb3j5lh9ybx2z9illl6qkg9d9m5-ncurses-6.0
    +---/nix/store/8lbpq1vmajrbnc96xhv84r87fa4wvfds-glibc-2.24 [...]
    +---/nix/store/n50qwzb3j5lh9ybx2z9illl6qkg9d9m5-ncurses-6.0 [...]
````

Maybe it's something broken with those specific applications.
