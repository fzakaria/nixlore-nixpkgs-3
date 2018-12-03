From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applications.audio.luppp: new package (at version 1.2.0)
Date: Mon, 03 Dec 2018 20:59:58 +0000
Message-ID: <51473.rc238434879@nixpkgs.nixlore.dev>
In-Reply-To: <51473.patch.2cb21b93a61c@nixpkgs.nixlore.dev>
References: <51473@nixpkgs.nixlore.dev> <51473.patch.2cb21b93a61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51473#discussion_r238434879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/luppp/default.nix b/pkgs/applications/audio/luppp/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "openAVproductions";
> +    repo = "openAV-Luppp";
> +    rev = "release-${version}";
> +    sha256 = "194yq0lqc2psq9vyxmzif40ccawcvd9jndcn18mkz4f8h5w5rc1a";
> +  };
> +
> +  buildInputs = [
> +    meson ninja pkgconfig jack2 cairo liblo libsndfile libsamplerate ntk

`meson ninja pkgconfig` are run during build so they should go to `nativeBuildInputs`.
