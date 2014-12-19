From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumWrapper : Flash not found, garbage collected?
Date: Fri, 19 Dec 2014 17:49:55 +0000
Message-ID: <5355.c67671847@nixpkgs.nixlore.dev>
In-Reply-To: <5355@nixpkgs.nixlore.dev>
References: <5355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5355#issuecomment-67671847
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't think of that for some reason, good idea!

```
[69:69:1219/094648:ERROR:ppapi_thread.cc(281)] Failed to load Pepper module from /nix/store/57p8jhiyl51c7sjhv9v5lkwm2zdyysj3-chromium-binary-plugins-flash/lib/libpepflashplayer.so (error: /nix/store/57p8jhiyl51c7sjhv9v5lkwm2zdyysj3-chromium-binary-plugins-flash/lib/libpepflashplayer.so: cannot open shared object file: Operation not permitted)
[56:56:1219/094648:ERROR:webplugin_delegate_proxy.cc(318)] Plug-in crashed on start
```

Hmm so it seems it can't find libpepflashplayer.so. I checked my store and the directory it is searching for doesn't exist. I garbage collected via 'nix-collect -d' after my most recent nixos-rebuild, perhaps it was garbage collected? I'll try rebuilding again.
