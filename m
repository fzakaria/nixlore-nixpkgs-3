From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Build Tensorflow and libtensorflow from source
Date: Tue, 16 Jul 2019 13:11:48 +0000
Message-ID: <64716.rc303899747@nixpkgs.nixlore.dev>
In-Reply-To: <64716.rc303888980@nixpkgs.nixlore.dev>
References: <64716@nixpkgs.nixlore.dev> <64716.rc303888980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64716#discussion_r303899747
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

BTW see also https://github.com/NixOS/nixpkgs/pull/64904 , I split it to a separate PR.
