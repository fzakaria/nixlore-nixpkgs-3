From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Sun, 16 Feb 2020 13:46:21 +0000
Message-ID: <79713.c586707893@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-586707893
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to another style didn't really help here - KCMs are still utterly broken (e.g. display KCM doesn't load the QML for positioning the displays).

According to `nix-env -q`, I have 0 pkgs in my environment, so nothing there should mess with me here...

Seeing `The environment variable QT_PLUGIN_PATH might be not correctly set` reminds me quite a bit of #27050
My `$QT_PLUGIN_PATH` contains 138 items - I wonder whether we're hitting some limit here which might cause this?
