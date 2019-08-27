From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: init at 0.5.0
Date: Tue, 27 Aug 2019 07:08:17 +0000
Message-ID: <67542.rc317923731@nixpkgs.nixlore.dev>
In-Reply-To: <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
References: <67542@nixpkgs.nixlore.dev> <67542.patch.e38f32a468c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67542#discussion_r317923731
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  postInstall = ''
> +    rm -r $out/bin   # ctest runner
> +    rm -r $dev/lib/  # protobuf artifacts, avoid false duplicates
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross-platform, high performance scoring engine for ML models ";

There is an extra space at the end of description
