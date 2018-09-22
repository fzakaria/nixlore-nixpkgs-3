From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sat, 22 Sep 2018 21:21:38 +0000
Message-ID: <47059.c423774333@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423774333
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `libfolks` seems to be missing to load from python as well.
```
Sep 22 23:18:24 ford .daemon.js-wrap[1807]: JS ERROR: Error: GLib.Error: g-invoke-error-quark: Could not locate folks_individual_aggregator_dup: libfolks.so.25: cannot open shared object file: No such file or directory (1)
                                            
                                            ** (process:1821): WARNING **: 23:18:24.160: Failed to load shared library 'libfolks.so.25' referenced by the typelib: libfolks.so.25: cannot open shared object file: No such file or directory
                                            Traceback (most recent call last):
                                              File "/nix/store/pz5by351z224chq80llps5k7lsass1ij-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/components/folks.py", line 428, in <module>
                                                Aggregator(loop, action)
                                              File "/nix/store/pz5by351z224chq80llps5k7lsass1ij-gnome-shell-gsconnect-20180922.1/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/service/components/folks.py", line 342, in __init__
                                                self._aggregator = Folks.IndividualAggregator.dup()
                                            GLib.Error: g-invoke-error-quark: Could not locate folks_individual_aggregator_dup: libfolks.so.25: cannot open shared object file: No such file or directory (1)
```
