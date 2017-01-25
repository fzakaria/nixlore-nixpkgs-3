From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell with `jre` pulls `jdk`
Date: Wed, 25 Jan 2017 22:43:27 +0000
Message-ID: <22140.c275256557@nixpkgs.nixlore.dev>
In-Reply-To: <22140@nixpkgs.nixlore.dev>
References: <22140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22140#issuecomment-275256557
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, if I build jre and cd into ./result, I have 

```
find . -type l -exec ls -la {} \; | grep -v 'jre' 
lrwxrwxrwx 3 root root 76 Dec 31  1969 ./bin -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/bin
lrwxrwxrwx 2 root root 102 Dec 31  1969 ./include/classfile_constants.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/classfile_constants.h
lrwxrwxrwx 2 root root 87 Dec 31  1969 ./include/jawt.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/jawt.h
lrwxrwxrwx 2 root root 84 Dec 31  1969 ./include/jawt_md.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/include/linux/jawt_md.h
lrwxrwxrwx 2 root root 96 Dec 31  1969 ./include/jdwpTransport.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/jdwpTransport.h
lrwxrwxrwx 2 root root 86 Dec 31  1969 ./include/jni.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/jni.h
lrwxrwxrwx 2 root root 83 Dec 31  1969 ./include/jni_md.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/include/linux/jni_md.h
lrwxrwxrwx 2 root root 88 Dec 31  1969 ./include/jvmti.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/jvmti.h
lrwxrwxrwx 2 root root 92 Dec 31  1969 ./include/jvmticmlr.h -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/jvmticmlr.h
lrwxrwxrwx 2 root root 86 Dec 31  1969 ./include/linux -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/include/linux
lrwxrwxrwx 2 root root 81 Dec 31  1969 ./share/man/man1 -> /nix/store/nw6c4hgdqzswwlddcx11kvnkm62nnl1j-openjdk-8u122b04/lib/openjdk/man/man1
```

Those all seem to be links to a non-jre derivation or do I see this wrong?
I would think this is where the runtime dependency comes from.
