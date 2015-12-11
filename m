From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darwin: serf build fails on darwin (sandbox)
Date: Fri, 11 Dec 2015 07:01:22 +0000
Message-ID: <11625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11625
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build passes with sandbox false.

```
clang-3.7: warning: argument unused during compilation: '-L/usr/lib'
ar rc libserf-1.a context.o incoming.o outgoing.o ssltunnel.o buckets/aggregate_buckets.o buckets/allocator.o buckets/barrier_buckets.o buckets/buckets.o buckets/bwtp_buckets.o buckets/chunk_buckets.o buckets/dechunk_buckets.o buckets/deflate_buckets.o buckets/file_buckets.o buckets/headers_buckets.o buckets/iovec_buckets.o buckets/limit_buckets.o buckets/mmap_buckets.o buckets/request_buckets.o buckets/response_body_buckets.o buckets/response_buckets.o buckets/simple_buckets.o buckets/socket_buckets.o buckets/ssl_buckets.o auth/auth.o auth/auth_basic.o auth/auth_digest.o auth/auth_spnego.o auth/auth_spnego_gss.o auth/auth_spnego_sspi.o
ar: temporary file: Operation not permitted
scons: *** [libserf-1.a] Error 1
scons: building terminated because of errors.
builder for ‘/nix/store/bsh3ss7wpaajazcxlaq717d4jbmk51pp-serf-1.3.7.drv’ failed with exit code 2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11625
