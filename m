From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breeze-plymouth: add optional nixos branding, enable for plasma5
Date: Fri, 10 Nov 2017 01:09:22 +0000
Message-ID: <31378.c343343797@nixpkgs.nixlore.dev>
In-Reply-To: <31378@nixpkgs.nixlore.dev>
References: <31378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31378#issuecomment-343343797
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Looking at the implementation of the breeze theme, I can see why you didn't make the branded variant independent from the breeze theme even though on the surface there is only the spinner in common. In the end though it may be better to extract it into a separate repository (if the breeze theme is independent from `breeze-text.so`) to make it the default NixOS theme (not restricting it to KDE users).

However, the current label under the logo is not useful or pretty. For me it reads `NixOS 18.03.git.db3d846` which makes it wider than the logo, but this git part of the version is just noise. I'd suggest either using `NixOS` for all versions, or `NixOS` for unstable and `NixOS 17.09` for the current release. (When the version is empty the theme adds a space after the name, which moves it off center with the logo. I guess this may be counteracted by prepending a space to the name.)

There is also a tiny issue that both commits add some spaces at the ends of the lines. It is better to configure your editor to automatically trim whitespace.
