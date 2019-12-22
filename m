From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wine series3
Date: Sun, 22 Dec 2019 13:37:18 +0000
Message-ID: <71216.rc360706037@nixpkgs.nixlore.dev>
In-Reply-To: <71216.rc337384615@nixpkgs.nixlore.dev>
References: <71216@nixpkgs.nixlore.dev> <71216.rc337384615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71216#discussion_r360706037
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation ((lib.optionalAttrs (buildScript != null) {
>    ++ lib.optionals stdenv.isDarwin (with pkgs.buildPackages.darwin.apple_sdk.frameworks; [
>       CoreServices Foundation ForceFeedback AppKit OpenGL IOKit DiskArbitration Security
>       ApplicationServices AudioToolbox CoreAudio AudioUnit CoreMIDI OpenAL OpenCL Cocoa Carbon
> +     # Needed for CFNotificationCenterAddObserver symbols.
> +	   pkgs.buildPackages.darwin.cf-private

Could you please revert this two lines?
