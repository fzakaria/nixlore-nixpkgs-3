From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: use gtk version passed through wxwidgets
Date: Tue, 12 Nov 2019 23:36:40 +0000
Message-ID: <73055.rc345503087@nixpkgs.nixlore.dev>
In-Reply-To: <73055.patch.ecf124f17111@nixpkgs.nixlore.dev>
References: <73055@nixpkgs.nixlore.dev> <73055.patch.ecf124f17111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73055#discussion_r345503087
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
>      file gettext wxGTK30 expat alsaLib
> -    libsndfile soxr libid3tag libjack2 lv2 lilv serd sord sratom suil gtk2
> +    libsndfile soxr libid3tag libjack2 lv2 lilv serd sord sratom suil wxGTK30.passthru.gtk

Should rather be:
```suggestion
    libsndfile soxr libid3tag libjack2 lv2 lilv serd sord sratom suil wxGTK30.gtk
```
