From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: use fetchFromGitHub
Date: Tue, 29 Jan 2019 12:12:57 +0000
Message-ID: <54692.rc251806917@nixpkgs.nixlore.dev>
In-Reply-To: <54692.rc251561054@nixpkgs.nixlore.dev>
References: <54692@nixpkgs.nixlore.dev> <54692.rc251561054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54692#discussion_r251806917
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -11,14 +11,16 @@ let
> [...]
>  
> -  src = fetchurl {
> -    url = https://github.com/clementine-player/Clementine/archive/1.3.1.tar.gz;
> -    sha256 = "0z7k73wyz54c3020lb6x2dgw0vz4ri7wcl3vs03qdj5pk8d971gq";
> +  src = fetchFromGitHub {
> +    owner = "clementine-player";
> +    repo = "Clementine";
> +    rev = "${version}";

Fixed
