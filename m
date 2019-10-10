From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel does not read /etc/bazelrc
Date: Thu, 10 Oct 2019 13:37:04 +0000
Message-ID: <70911.c540586133@nixpkgs.nixlore.dev>
In-Reply-To: <70911@nixpkgs.nixlore.dev>
References: <70911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70911#issuecomment-540586133
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be in favour of keeping support for all paths specified in the documentation - having a system-wide `/etc/bazel.bazelrc` is something people might want to make use of, so we shouldn't take away that possibility.

We currently set the following options in bazelrc:
```
      build --distdir=${distDir}
      fetch --distdir=${distDir}
      build --copt="$(echo $NIX_CFLAGS_COMPILE | sed -e 's/ /" --copt="/g')"
      build --host_copt="$(echo $NIX_CFLAGS_COMPILE | sed -e 's/ /" --host_copt="/g')"
      build --linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt="-Wl,/g')"
      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
      build --host_javabase='@local_jdk//:jdk'
      build --host_java_toolchain='${javaToolchain}'
```

We should either patch these as defaults into nixos, or introduce reading from a distro-provided location (should be coordinated with bazel upstream).

I think adding a wrapper is a bit too much for all these options.
