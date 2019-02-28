From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage was broken by c88337
Date: Thu, 28 Feb 2019 09:20:59 +0000
Message-ID: <55290.c468198497@nixpkgs.nixlore.dev>
In-Reply-To: <55290@nixpkgs.nixlore.dev>
References: <55290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55290#issuecomment-468198497
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh no, I found another aspect of this which is still broken :(. I think it's still covered under this issue, so I think we should reopen this one rather than file another, is that okay?

There's still a problem when you have a `runAsRoot` command in the `buildImage` command: the layers from the base image aren't present.

Here's my repro from above with that addition:
```
with import <nixpkgs> {};
with dockerTools;

rec {

  baseImage = pullImage {
    imageName = "codedown/nix-base-ubuntu";
    finalImageTag = "latest";
    imageDigest = "sha256:c8b60468bff9f4f1c0ea6e1e3db6cd15a62dec0a0559a5b368b7a87faa1094e1";
    os = "linux";
    arch = "amd64";
    sha256 = "1iz0nhf13qdvyc2h1nsghbbif9y89iff4jx15dp47s9dqkcvsifm";
  };

  test = buildImage {
    name = "repro";

    fromImage = baseImage;
    tag = "latest";
    created = "now";

    runAsRoot = ''
      #!${stdenv.shell}
      ${shadowSetup}

      # This should show the user "user" present in the fromImage, but it doesn't
      cat /etc/passwd
    '';

    config = {
      WorkingDir = "/home/user";
    };
  };
}
```
If you run `nix-build default.nix -A test -o test.tar.gz` and look at the build output, you'll see the output of the `cat /etc/passwd` command. Because the base image I'm using has an added user named "user", you should see a line like this:
```
user:x:1000:1000:,,,:/home/user:/bin/bash
```
but due to the regression from c88337c9aca9d91804da7d1d05960c88e17455c9 you don't see that line. This is preventing me from doing some extra setup that depends on stuff in the base image.

Any chance you can see a fix @nlewo ? :)
