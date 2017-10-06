From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tqsl: init at 2.3.1
Date: Fri, 06 Oct 2017 02:36:34 +0000
Message-ID: <30145.rc143099806@nixpkgs.nixlore.dev>
In-Reply-To: <30145.rc143098312@nixpkgs.nixlore.dev>
References: <30145@nixpkgs.nixlore.dev> <30145.rc143098312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30145#discussion_r143099806
X-GitHub-Login: ghost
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

I used libssl because I saw some other package do it.

You're right; I don't need those. I forgot they'd automatically be in scope.
