From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 13:09:04 +0000
Message-ID: <64716.rc303898299@nixpkgs.nixlore.dev>
In-Reply-To: <64716.rc303888980@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.rc303888980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303898299
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/nix-hacks.patch b/pkgs/development/tools/build-managers/bazel/nix-hacks.patch
> @@ -1,31 +1,3 @@
> [...]
> --        } else {
> --          // So that we are in a consistent state if something happens while fetching the repository
> --          markerPath.delete();
> --          return null;
> --        }
> -       } catch (IOException e) {
> -         throw new RepositoryFunctionException(e, Transience.TRANSIENT);
> -       }

Indeed, this works now because we just delete the markers instead of patching them. I suppose when I implemented this back in fe153d73ce3add3f0733469c40b1748cd0743e5f and ba9cde1dd55532f673c3fd64bce62290c19b4e32 I either didn't try just removing the markers (?) or somehow it didn't work.
