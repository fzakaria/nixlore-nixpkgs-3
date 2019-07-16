From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 12:50:46 +0000
Message-ID: <64716.rc303888980@nixpkgs.nixlore.dev>
In-Reply-To: <64716.r262390596@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.r262390596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303888980
X-GitHub-Login: uri-canva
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

Why is ignoring the markers not necessary anymore? I thought it was necessary because we patch the markers to make them deterministic, but was it only necessary in the past maybe because we deleted the markers instead of patching them? I'm not comfortable with removing code without understand why it's there in the first place, can you find out?
