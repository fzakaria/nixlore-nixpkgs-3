From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restore cross-patch-shebangs branch
Date: Thu, 01 Nov 2018 20:34:43 +0000
Message-ID: <49608.rc230188284@nixpkgs.nixlore.dev>
In-Reply-To: <49608.patch.2f2e635dd543@nixpkgs.nixlore.dev>
References: <49608@nixpkgs.nixlore.dev> <49608.patch.2f2e635dd543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49608#discussion_r230188284
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -278,8 +278,8 @@ in rec {
>      # enables patchShebangs above. Unfortunately, patchShebangs ignores our $SHELL setting
>      # and instead goes by $PATH, which happens to contain bootstrapTools. So it goes and
>      # patches our shebangs back to point at bootstrapTools. This makes sure bash comes first.

Edit this comment to match the new reality, too? I also feel like if we can use your `disallowRequisites` patch with this, we can skip `pkgs.bash` in either list, which would be best. I'd be very down to collaborate getting all the stdenv deps to use `strictDeps` :).
