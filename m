From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: include docker-credential-gcloud script
Date: Thu, 16 Aug 2018 20:55:17 +0000
Message-ID: <44886.c413681713@nixpkgs.nixlore.dev>
In-Reply-To: <44886@nixpkgs.nixlore.dev>
References: <44886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44886#issuecomment-413681713
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit @benley I don't think that the two binaries are the same thing, and that both serve a purpose, and that this PR should be re-opened and applied.

I use the sdk subcommand `gcloud docker`, and recent versions have started printing a deprecation warning:

```
WARNING: `gcloud docker` will not be supported for Docker client versions above 18.03.

As an alternative, use `gcloud auth configure-docker` to configure `docker` to
use `gcloud` as a credential helper, then use `docker` as you would for non-GCR
registries, e.g. `docker pull gcr.io/project-id/my-image`. Add
`--verbosity=error` to silence this warning: `gcloud docker
--verbosity=error -- pull gcr.io/project-id/my-image`.

See: https://cloud.google.com/container-registry/docs/support/deprecation-notices#gcloud-docker
```

That command, `gcloud auth configure-docker`, wants you to have `*-gcloud` in your path, not `*-gcr`:

```
$ nix run nixpkgs.docker nixpkgs.google-cloud-sdk nixpkgs.docker-credential-gcr --command gcloud auth configure-docker
WARNING: `docker-credential-gcloud` not in system PATH.
gcloud's Docker credential helper can be configured but it will not work until this is corrected.
# ...
```

Finally, I tried simply renaming the `*-gcr` binary to `*-gcloud`, and it did not work.

It's true that `*-gcr` has its own source repository, and is useful for people who don't use the cloud sdk, but the latter is shipped with the sdk, and seems like it will soon be required by those of us who do use it.

So, again, I think this PR should be re-opened and applied. :)
