From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tqsl: init at 2.3.1
Date: Fri, 06 Oct 2017 02:17:58 +0000
Message-ID: <30145.rc143098312@nixpkgs.nixlore.dev>
In-Reply-To: <30145.patch.a6d570dd496c@nixpkgs.nixlore.dev>
References: <30145@nixpkgs.nixlore.dev> <30145.patch.a6d570dd496c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30145#discussion_r143098312
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16722,6 +16722,16 @@ with pkgs;
> [...]
> +  tqsl = callPackage ../applications/misc/tqsl {
> +    cmake = cmake;
> +    expat = expat;
> +    libssl = openssl;
> +    zlib = zlib;
> +    db = db;
> +    curl = curl;
> +    wxGTK = wxGTK;

I don't think you need these? Also why not just name `libssl` `openssl`?
