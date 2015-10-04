From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Sun, 04 Oct 2015 12:01:55 +0000
Message-ID: <10204.c145339871@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145339871
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I imagined:

At runtime:

```
$ EXTRA_BIND_MOUNTS="/data=/host-data /foo" nix-shell -A mychroot  # /foo is the same as /foo=/foo
```

At build-time:

```
  mychroot = (buildFHSUserEnv {
    name = "mychroot";
    pkgs = [ a b c ];
    extraBindMounts = [ "/data=/data" "/foo" ];
  }).env;
```

Or maybe just re-use the "profile" argument?

```
  mychroot = (buildFHSUserEnv {
    name = "mychroot";
    pkgs = [ a b c ];
    profile = ''
      export EXTRA_BIND_MOUNTS="/data=/host-data /foo"
    '';
  }).env;
```
