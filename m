From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Mon, 16 Oct 2017 18:51:36 +0000
Message-ID: <30434.c336993616@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-336993616
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also failing on `Error: mkdir('/tmp/.bazel')` I simply checked out `abbradar/tensorflow` and ran:

```bash
$ nix-build --option build-use-sandbox true -E 'with import ./default.nix {}; pythonPackages.tensorflow.override {cudaSupport = true; cudaCapabilities = ["3.7" "6.1"];}'
```

I had this problem with my impure Tensorflow derivation too (I need to build with a specific Bazel version), and hacked around it with:

```nix
bazel.overrideAttrs (a: rec
    {
        preBuild = ''
            rm -rf /tmp/.bazel
        '';

        postFixup = ''
            rm -rf /tmp/.bazel
        '';
    });
```
