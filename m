From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Fri, 02 Feb 2018 02:26:16 +0000
Message-ID: <31168.c362466527@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-362466527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still do not understand why this happens. We run a wrapper in file `$out/share/org.gnome.Characters/org.gnome.Characters` containing

```shell
#! /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash -e
# […]
exec -a "$0" "/nix/store/mqapsqd9vx6zq11kp5cfbrp2f3622312-gnome-characters-3.26.2/share/org.gnome.Characters/.org.gnome.Characters-wrapped"  "${extraFlagsArray[@]}" "$@"
```

That one executes `.org.gnome.Characters-wrapped` but with the original name (from `$0`). Should not that make it into `argv[0]`?

-----

I have constructed a pair of simple programs that demonstrate this issue:

##### `./demo`
```shell
#! /nix/store/i0ay05pqkbnvpfijm52mmlrp6kmkl80c-bash-4.4-p12/bin/bash -e
exec -a "$0" ./printer "$@"
```

##### `./printer`
```javascript
#!/nix/store/08i852gjzi5kvv50c3dshxgvd658gqbp-gjs-1.50.2/bin/gjs
log(imports.package._findEffectiveEntryPointName());
```

I would expect demo to be printed but this is not the case:

```ShellSession
$ ./demo fooo bar baz
Gjs-Message: JS LOG: printer
```

What is worse, this behaviour is expected, according to [How programs get run](https://lwn.net/Articles/630727/):

> Things change slightly when the program being invoked is a script rather than a binary program. […] Secondly, the initial argument to the script is now the script filename, rather than the "zero" value that the invoker specified.

----

We should probably take a look at Polari where it somehow works. Maybe, using hardcoded program name for loading the gresource file?
