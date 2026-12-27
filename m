From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobufc: enableParallelBuilding = true
Date: Sun, 27 Dec 2026 20:22:24 +0000
Message-ID: <607820.r6523549203@nixpkgs.nixlore.dev>
In-Reply-To: <607820@nixpkgs.nixlore.dev>
References: <607820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607820#pullrequestreview-6523549203
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

With help from GPT-6.2 Sol:

Nope, parallel building doesn't work.

The Makefile lists the generated `.cc` and `.h` as independent targets. Each runs the same `protoc` command, which writes both files. A parallel build can therefore run two writers for the same paths.

[protobuf-c 1.5.2 `Makefile.am:116–117`](https://github.com/protobuf-c/protobuf-c/blob/v1.5.2/Makefile.am#L116-L117)

```make
protobuf-c/protobuf-c.pb.cc protobuf-c/protobuf-c.pb.h: @PROTOC@ $(top_srcdir)/protobuf-c/protobuf-c.proto
	$(AM_V_GEN)@PROTOC@ -I$(top_srcdir) --cpp_out=$(top_builddir) $(top_srcdir)/protobuf-c/protobuf-c.proto
```

Alternatively we can switch to the cmake build system.
