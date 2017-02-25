From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sat, 25 Feb 2017 15:57:04 +0000
Message-ID: <14874.c282492717@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-282492717
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this problem right now: Trying to install NixOS on my laptop but keep getting `cannot resolve cache.nixos.org`.

Here's the error message:
```
*** Downloading ‘https://cache.nixos.org/nar/1y58zw8bn7mvh2k4q43dsxd3rnvy99951ryl5ab2xff881xmmrq0.nar.xz’ to ‘/nix/store/vdzcirdh61lh6nm4q3pdfndvb7jlj1jd-local-cmds’...
curl: (6) Couldn't resolve host 'cache.nixos.org'
/nix/store/5cpnwwnasypdi7p0av6qbaf52y99gmdz-xz-5.2.2-bin/bin/xz: (stdin): File format not recognized
error: unexpected end-of-file
download of ‘https://cache.nixos.org/nar/1y58zw8bn7mvh2k4q43dsxd3rnvy99951ryl5ab2xff881xmmrq0.nar.xz’ failed: No such file or directory
could not download ‘/nix/store/vdzcirdh61lh6nm4q3pdfndvb7jlj1jd-local-cmds’ from any binary cache
fetching path ‘/nix/store/vdzcirdh61lh6nm4q3pdfndvb7jlj1jd-local-cmds’ failed with exit code 1
fetching path ‘/nix/store/gmfb793zhqii5kybag6wq2240x2wd36i-libcap-2.25’...
killing process 24062
cannot build derivation ‘/nix/store/xdwhjhid75dc3wivlq56mvzj84qjjvvf-nixos-system-chatsubo-16.09.1785.05eb31f.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xdwhjhid75dc3wivlq56mvzj84qjjvvf-nixos-system-chatsubo-16.09.1785.05eb31f.drv’ failed
```

I tried adding the `nix.extraOptions` to my configuration.nix like @cessationoftime did. No luck.

Is there any other workaround I can try?
