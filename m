From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.0.399860.0429 -> 5.0.403652.0509
Date: Thu, 14 May 2020 10:23:25 +0000
Message-ID: <87686.c628541511@nixpkgs.nixlore.dev>
In-Reply-To: <87686@nixpkgs.nixlore.dev>
References: <87686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87686#issuecomment-628541511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I also noticed that and it seemed peculiar, it happens here for me:

```
automatically fixing dependencies for ELF files
warning: working around a Linux kernel bug by creating a hole of 2097152 bytes in ‘/nix/store/dcj8q73hv242xxzcgiq3hrk8z40m0f17-zoom-us-5.0.403652.0509/share/zoom-us/.ZoomLauncher-wrapped’
searching for dependencies of /nix/store/dcj8q73hv242xxzcgiq3hrk8z40m0f17-zoom-us-5.0.403652.0509/share/zoom-us/.ZoomLauncher-wrapped
```

I think it's autopatchelfHook that's running there at that "almost stale" phase and it's here where stuff happen:

https://github.com/NixOS/nixpkgs/blob/39b92f6e45534658b49e79c78154df6333af8472/pkgs/build-support/setup-hooks/auto-patchelf.sh#L114-L149

Though I have no idea what makes that function slow.
