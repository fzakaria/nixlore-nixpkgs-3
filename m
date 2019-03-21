From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Thu, 21 Mar 2019 09:19:16 +0000
Message-ID: <57837.c475158422@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-475158422
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update, to reduce the scope to just vaapi! I've built your latest version and the `unknown libva` error is gone now. However, the build doesn't seem to play [any h264](https://durian.blender.org/wp-content/content/download.html) videos now.

If you want to test for yourself, you can install [my build](https://github.com/bendlas/nixpkgs/commit/027b370124dff8745f651f941b4304e2f67bc904):
```
curl -L https://bendlas.net/public/chromium-vaapi.nar.xz | xz -d | sudo nix-store --import
```
and run it by
```
/nix/store/g6804n7m3028ccp175x06m2w6h41iq8i-chromium-73.0.3683.75/bin/chromium --user-data-dir=/tmp/va-chr
```
