From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qstopmotion: init -> 2.3.2
Date: Sat, 17 Jun 2017 17:29:16 +0000
Message-ID: <26669.rc122573177@nixpkgs.nixlore.dev>
In-Reply-To: <26669.patch.40e231172ad7@nixpkgs.nixlore.dev>
References: <26669@nixpkgs.nixlore.dev> <26669.patch.40e231172ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26669#discussion_r122573177
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +		];
> +
> +  nativeBuildInputs = [ pkgconfig cmake gettext libgphoto2 gphoto2 libxml2 libv4l ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.qstopmotion.org";
> +    description = "Create stopmotion animation with a (web)camera";
> +    longDescription = '' Qstopmotion is a tool to create stopmotion

This will give wrong indentation. Try this instead:

```
  longDescription = ''
    Qstopmotion is a ....
  '';
```
