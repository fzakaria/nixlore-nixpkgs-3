From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Fri, 03 Nov 2017 18:45:40 +0000
Message-ID: <31168.c341793501@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-341793501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is caused by the DBus service file linking to `$out/share/org.gnome.Characters/org.gnome.Characters`.

The simplest solution is changing the `Exec` key like we have done [in `gnome-maps`](https://github.com/NixOS/nixpkgs/blob/1729e9ea25b5497ae1c70deab69d88d598a4c355/pkgs/desktops/gnome-3/apps/gnome-maps/default.nix#L24-L28) but there is also `org.gnome.Characters.BackgroundService` which is not available in `bindir`.

We can wrap the files in `share` but then, it does not work because GJS [tries](https://github.com/GNOME/gjs/blob/a2f12538c4b6166fbb08446c480334ee861ef327/modules/package.js#L158) to load data based on `.*-wrapped` filename. It is possible to override the program name retrieval function in `$out/share/org.gnome.Characters/org.gnome.Characters` but it is ugly:

```diff
 #!/nix/store/zk0kkldfc0d93s361gy49l40hm3fx1b9-gjs-1.48.6/bin/gjs
+imports.package._findEffectiveEntryPointName = () => 'org.gnome.Characters';
 imports.package.init({ name: "org.gnome.Characters",
                        version: "3.24.0",
                        prefix: "/nix/store/81zbbpshx7ivi68pvjjwgh6qxymx51iq-gnome-characters-3.24.0",
                        libdir: "/nix/store/81zbbpshx7ivi68pvjjwgh6qxymx51iq-gnome-characters-3.24.0/lib" });
 imports.package.run(imports.main);
```

Optimally, we would patch gjs to return correct `System.programInvocationName`, which is where the [retrieval function](https://github.com/GNOME/gjs/blob/a2f12538c4b6166fbb08446c480334ee861ef327/modules/package.js#L51) gets the program name from but I cannot find where is it instantiated.
