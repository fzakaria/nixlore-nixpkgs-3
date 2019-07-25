From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel: clear markers completely
Date: Thu, 25 Jul 2019 13:36:13 +0000
Message-ID: <65374.rc307298798@nixpkgs.nixlore.dev>
In-Reply-To: <65374.patch.326a522fd3fc@nixpkgs.nixlore.dev>
References: <65374@nixpkgs.nixlore.dev> <65374.patch.326a522fd3fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65374#discussion_r307298798
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/nix-hacks.patch b/pkgs/development/tools/build-managers/bazel/nix-hacks.patch
> @@ -1,7 +1,39 @@
> [...]
> +-        if (verified) {
> +-          return new Fingerprint().addString(content).digestAndReset();
> +-        } else {
> +-          // So that we are in a consistent state if something happens while fetching the repository
> +-          markerPath.delete();
> +-          return null;
> +-        }
> ++        return new Fingerprint().addString(content).digestAndReset();

At this point rather than clearing out the markers and reading the empty files why not hardcode an empty string and delete the markers completely?
