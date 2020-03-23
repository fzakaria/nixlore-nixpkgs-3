From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 12:21:35 +0000
Message-ID: <81079.rc396410077@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc396294276@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc396294276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r396410077
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch b/pkgs/desktops/gnome-3/extensions/text-translator/fix-deps.patch
> @@ -0,0 +1,58 @@
> [...]
> +index 469e29d..0daaa1b 100644
> +--- a/google_tts.js
> ++++ b/google_tts.js
> +@@ -8,6 +8,8 @@ var GoogleTTS = class GoogleTTS {
> +     constructor() {
> +         Gst.init(null);
> + 
> ++        imports.gi.Gst.Registry.get().scan_path('@gstPlugins@');

Got it, done!
