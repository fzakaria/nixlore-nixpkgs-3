From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Depend on curl.dev to provide `curl-config`.
Date: Wed, 15 May 2019 01:46:42 +0000
Message-ID: <61527.c492472507@nixpkgs.nixlore.dev>
In-Reply-To: <61527@nixpkgs.nixlore.dev>
References: <61527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61527#issuecomment-492472507
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Hmm, you're right, something isn't working yet.

Without this PR I get the failure:

```
/nix/store/5p8qcz6i13ymgf80kimhx2g9pb5r5nia-bash-4.4-p23/bin/bash: curl-config: command not found
    LINK git-remote-http
/nix/store/qpcc9hlyq5gnpaf2x4b6xfdkzas9dxcy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: http.o: in function `process_curl_messages':
/build/git-2.21.0/http.c:261: undefined reference to `curl_multi_info_read'
/nix/store/qpcc9hlyq5gnpaf2x4b6xfdkzas9dxcy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /build/git-2.21.0/http.c:281: undefined reference to `curl_multi_info_read'
...
```

With this PR I apparently get further (though "further" might also just be parallel-compilation-interleaving), but do get a glibc error:

```
    LINK git-remote-http
    LINK git
/nix/store/qpcc9hlyq5gnpaf2x4b6xfdkzas9dxcy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: warning: ld-linux-x86-64.so.2, needed by /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/lib/libpthread.so.0, not found (try using -rpath or -rpath-link)
/nix/store/qpcc9hlyq5gnpaf2x4b6xfdkzas9dxcy-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/lib/libpthread.so.0: undefined reference to `_dl_allocate_tls@GLIBC_PRIVATE'
```
