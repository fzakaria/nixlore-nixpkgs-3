From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg: Elixir -> "invalid token: ${PATH:+:}$PATH"
Date: Thu, 09 Oct 2014 04:02:31 +0000
Message-ID: <4429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4429
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to recreate:
- setup the phoenix framework (https://github.com/phoenixframework/phoenix)
- follow steps 1, 2 and 3
### What should happen:
- execute phoenix on BEAM without thrown exceptions and including all dependencies.
### What happens:
- The below is the command that throws an exception as part of phoenix's `./run.sh`

```

elixirEnv:[stewart@rivergod:~/dev/elx]$ echo $PATH
/nix/store/7hcb4lvz1z239zz4crxiy87b3hh2wy4i-emacs-24.3/bin:/nix/store/rlh7fhvy1dgvqp9lzgzcaxlg9ixyhwrh-git-2.1.0/bin:/nix/store/a9caff15cg8ywvg9pz6np7dhn4gc7ksc-elixir-1.0.0/bin:/nix/store/6qq1mzzrinsc8zlk02x0scmfi9aw3shr-tig-2.0.3/bin:/nix/store/g3gxsxv3xiki0lvviy4xqjx7ikh3nwrc-erlang-17.3/bin:/nix/store/mjsqkc0ghy7z3ji5mafnkdsdaq091vn4-rebar-2.5.1/bin:/nix/store/pbbk4wljfr1dlkck11k8aj8p8glw2c3g-riak-1.3.1/bin:/nix/store/jcn39bfa9m93zai66mb1jg1ns4cazxds-wget-1.15/bin:/nix/store/d69sq8diy1xalns2p5g0ygwy1kkfsmxw-gcc-wrapper-4.8.3/bin:/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/bin:/nix/store/0x2125kmj8b4mf9hzqpx39m0w8jjgy1i-findutils-4.4.2/bin:/nix/store/hpnr7bmm53ra23xl8q7735f3xnkgjnmr-diffutils-3.3/bin:/nix/store/pq0kvrsqsr1kfxmyx82yv4nfj3hk7hr0-gnused-4.2.2/bin:/nix/store/wy6rp99f93j720ara5j40gzf6vwprw78-gnugrep-2.14/bin:/nix/store/iz8jfz2x387pj57xfd8b463jhjbrx2w4-gawk-4.1.0/bin:/nix/store/vjkl65bpzl39nfskl31x43x4bwipfqg3-gnutar-1.27.1/bin:/nix/store/p0z2yw63cqwv0ics21s70ys4lc75swin-gzip-1.6/bin:/nix/store/qcpcs24jzqa0v7ks06f7289mx3ghsly8-bzip2-1.0.6/bin:/nix/store/y9sif6rflwy4djfn3g66iih7cymr45sg-gnumake-3.82/bin:/nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50/bin:/nix/store/0mbdmymwvs4i04wvhd4plz51is4f1qbp-patch-2.7.1/bin:/nix/store/lla8bj7kp6v306hi8rykmgxzrk9ld6cs-xz-5.0.5/bin:/nix/store/n2zcibvfxg6k2wpiipd8bzmc46q0vjy6-gcc-4.8.3/bin:/nix/store/ycmsiznf2484vbjwmj57jdy2ncyrj7fj-binutils-2.23.1/bin:/nix/store/i11d0d4015p0vbdnjq7lb509v9pwp049-glibc-2.19/bin:/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/bin:/nix/store/39617251zn6r61lx80175yghhagmvi4z-kde-workspace-4.11.6/bin:/home/stewart/bin:/var/setuid-wrappers:/home/stewart/.nix-profile/bin:/home/stewart/.nix-profile/sbin:/home/stewart/.nix-profile/lib/kde4/libexec:/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/nix/var/nix/profiles/default/lib/kde4/libexec:/run/current-system/sw/bin:/run/current-system/sw/sbin:/run/current-system/sw/lib/kde4/libexec

elixirEnv:[stewart@rivergod:~/dev/elx]$ cat /nix/store/a9caff15cg8ywvg9pz6np7dhn4gc7ksc-elixir-1.0.0/bin/mix 
#! /nix/store/s4y96bp8xzjmlgwqqkmkgh0q9s7khdqb-bash-4.2-p50/bin/bash -e
export PATH=/nix/store/g3gxsxv3xiki0lvviy4xqjx7ikh3nwrc-erlang-17.3/bin:/nix/store/mbq4nwsyjf3wpj00pxls75pikczizs16-coreutils-8.21/bin${PATH:+:}$PATH
exec /nix/store/a9caff15cg8ywvg9pz6np7dhn4gc7ksc-elixir-1.0.0/bin/.mix-wrapped "${extraFlagsArray[@]}" "$@"

elixirEnv:[stewart@rivergod:~/chaatz/elx]$ cat /nix/store/a9caff15cg8ywvg9pz6np7dhn4gc7ksc-elixir-1.0.0/bin/.mix-wrapped 
#!/usr/bin/env elixir
# Reminder: apply any changes in this file to bin\mix.bat
Mix.start
Mix.CLI.main

elixirEnv:[stewart@rivergod:~/dev/elx]$ cat run.sh 
#!/bin/bash

MIX_ENV=prod mix compile.protocols
MIX_ENV=prod PORT=4001 elixir -pa _build/prod/consolidated -S mix phoenix.start

elixirEnv:[stewart@rivergod:~/dev/elx]$ ./run.sh 
Consolidated Poison.Decoder
Consolidated Poison.Encoder
Consolidated Plug.Exception
Consolidated Phoenix.Html.Safe
Consolidated Range.Iterator
Consolidated Access
Consolidated Collectable
Consolidated List.Chars
Consolidated String.Chars
Consolidated Inspect
Consolidated Enumerable
Consolidated protocols written to _build/prod/consolidated
** (SyntaxError) /nix/store/a9caff15cg8ywvg9pz6np7dhn4gc7ksc-elixir-1.0.0/bin/mix:2: invalid token: ${PATH:+:}$PATH
    (elixir) lib/code.ex:316: Code.require_file/2

```

The exception is thrown from this line of code: https://github.com/elixir-lang/elixir/blob/master/lib/elixir/lib/code.ex#L316

Possible useful dialogue could be here: https://github.com/elixir-lang/elixir/issues/2811
### Versions:

OS: NixOS
Erlang: 17
Elixir: 1.0.0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4429
