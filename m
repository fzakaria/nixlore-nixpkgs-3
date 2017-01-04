From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 11:15:39 +0000
Message-ID: <21606.c270348688@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270348688
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's better but I still don't have necessary space for downloading all the AOSP now (I can meddle with manifests but I don't have this much time).

Interesting fact: Arch Linux's Java doesn't reference `libcrypto`:

```
[root@e7e065246fe8 /]# ldd `which java`
	linux-vdso.so.1 (0x00007ffc5e96b000)
	libpthread.so.0 => /usr/lib/libpthread.so.0 (0x00007fc623d26000)
	libz.so.1 => /usr/lib/libz.so.1 (0x00007fc623b10000)
	libjli.so => /usr/lib/jvm/java-8-openjdk/jre/bin/../lib/amd64/jli/libjli.so (0x00007fc623902000)
	libdl.so.2 => /usr/lib/libdl.so.2 (0x00007fc6236fe000)
	libc.so.6 => /usr/lib/libc.so.6 (0x00007fc623360000)
	/lib64/ld-linux-x86-64.so.2 (0x00007fc623f43000)
```

I think they link statically more things than we are.
