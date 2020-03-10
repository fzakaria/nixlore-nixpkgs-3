From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Tue, 10 Mar 2020 23:59:25 +0000
Message-ID: <82291.rc390677800@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r390677800
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "ams";
> +  version = "2.1.2";
> +  rev = "a47d45272a1c387c1cfc37b9e82d6245429a3117";
> +
> +  src = fetchgit {
> +    inherit rev;

rev doesn't need to be at the top level
```suggestion
    rev = "a47d45272a1c387c1cfc37b9e82d6245429a3117";
```
