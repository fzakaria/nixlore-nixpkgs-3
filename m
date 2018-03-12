From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: couchdb: build fails with erlang issue
Date: Mon, 12 Mar 2018 12:35:47 +0000
Message-ID: <36823.c372294868@nixpkgs.nixlore.dev>
In-Reply-To: <36823@nixpkgs.nixlore.dev>
References: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372294868
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further data point - on my machine (NixOS 17.09 with nixStable2, building from recent-ish master) the `gtk-doc` reverts only work if I let Nix use Erlang from the binary cache. If I however try to rebuild both Erlang and the affected package then Erlang build succeeds but the package itself fails. If I do the same with Nix 1.11.16 then both Erlang and the package build.

This looks to be related to what can be seen on Hydra here - https://hydra.nixos.org/build/70845721/log -> CTRL-F "cp: cannot stat". The error looks to be produced by the `Install` script which I believe is ran by `/bin/sh` and contains the following statement:

```
cp -p ../releases/19/start_*.boot .
```

(I believe this is the source of the script - https://github.com/mfoemmel/erlang-otp/blob/master/erts/etc/unix/Install.src#L148)

A quick experiment shows that the sandbox `/bin/sh` on 17.09 with nixStable2 somehow cannot deal with such globbing pattern which doesn't get expanded and so the argument is treated literally, and results in files missing in the Erlang package.

So it seems the issue here is that something in the dependency triggers an Erlang rebuild and I suspect the build may land on a Hydra builder with a feature-limited sandbox `/bin/sh` producing a non-working Erlang package. It's a guess but perhaps the results vary between both the different builders and locally depending on the Nix version and from which nixpkgs version it was obtained.
