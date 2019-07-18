From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: derivation includes a config file that is ignored and produces warning
Date: Thu, 18 Jul 2019 08:47:05 +0000
Message-ID: <65011.c512725147@nixpkgs.nixlore.dev>
In-Reply-To: <65011@nixpkgs.nixlore.dev>
References: <65011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65011#issuecomment-512725147
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I got it, it's due to the `--no*_rc` options.
```
/nix/store/9lig7jvdsy6l97dj7p8w3761hylqfrpx-bazel-0.28.0/bin/bazel --nosystem_rc --nohome_rc --noworkspace_rc version
WARNING: The following rc files are no longer being read, please transfer their contents or import their path into one of the standard rc files:
/Users/uri/github/bazelbuild/bazel/.bazelrc
/nix/store/9lig7jvdsy6l97dj7p8w3761hylqfrpx-bazel-0.28.0/etc/bazelrc
```
