From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the google-cloud-sdk package
Date: Wed, 06 May 2015 01:22:43 +0000
Message-ID: <7717.c99280916@nixpkgs.nixlore.dev>
In-Reply-To: <7717@nixpkgs.nixlore.dev>
References: <7717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7717#issuecomment-99280916
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks pretty good.

I think there are a couple improvements you can make:

Try moving the `builder.sh` stuff into `default.nix`. Something like:

``` nix
  buildPhase = "true";

  installPhase = ''
    mkdir -p "$out"
    tar -xzf "$src" -C "$out" google-cloud-sdk

    # create wrappers with correct env
    for program in gcloud bq gsutil git-credential-gcloud.sh; do
      programPath="$out/google-cloud-sdk/bin/$program"
      wrapper="$out/bin/$program"
      makeWrapper "$programPath" "$wrapper" \
          --set CLOUDSDK_PYTHON "$python27/bin/python" \
          --prefix PYTHONPATH : "$(toPythonPath $crcmod)"
    done

    # install man pages
    mv "$out/google-cloud-sdk/help/man" "$out"

    # setup bash completion
    mkdir -p "$out/etc/bash_completion.d/"
    mv "$out/google-cloud-sdk/completion.bash.inc" "$out/etc/bash_completion.d/gcloud.inc"
  '';
```

Also, I think you're missing gcutil here:

```
for program in gcloud bq gsutil git-credential-gcloud.sh; do
```
