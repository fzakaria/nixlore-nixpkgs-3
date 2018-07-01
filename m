From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Sun, 01 Jul 2018 01:43:22 +0000
Message-ID: <42554.c401577350@nixpkgs.nixlore.dev>
In-Reply-To: <42554@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#issuecomment-401577350
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having several problems if I want to use dfhack:

First, it's missing a symbol which is apparently found in unfuck or libgraphics.so.

```Using /home/df/.local/share/df_linux as Dwarf Fortress overlay directory.
If you do any changes in it, don't forget to clean it when updating the game version!
We try to detect changes based on data directories being symbolic links -- keep this in mind.

/nix/store/f91i0ahbshkqpd619y7jpw866iafyghc-dwarf-fortress-env-0.44.11/libs/Dwarf_Fortress: symbol lookup error: /nix/store/f91i0ahbshkqpd619y7jpw866iafyghc-dwarf-fortress-env-0.44.11/hack/libdfhack.so: undefined symbol: _ZN8rendererD1Ev
```

If I add the following to `wrapper/dwarf-fortress-init.in`:

```sh
unfuck_dir="@unfuck@"
if [ ! -z "$unfuck_dir" ]; then
  export LD_LIBRARY_PATH="$unfuck_dir:$LD_LIBRARY_PATH"
  export LD_PRELOAD="$unfuck_dir/libgraphics.so:$LD_PRELOAD"
fi
```

And the following to `wrapper/default.nix`:

```nix
    unfuck = if stdenv.isLinux then "${dfunfuck}/lib" else ""
```

Then this happens:

```
mkdir: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/ilbirzqw57lfhk6x8m53c6fa5ygll4kn-dwarf_fortress_unfuck-0.44.11/lib/libgraphics.so)
mkdir: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/kxlczbgs4prbil5gsvicbrjs6f951fk9-libpulseaudio-11.1/lib/pulseaudio/libpulsecommon-11.1.so)
mkdir: /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6: version `GLIBC_2.27' not found (required by /nix/store/zajwxkz8al80j8vrmfv8kacbsbs09rxw-systemd-238-lib/lib/libsystemd.so.0)
```
