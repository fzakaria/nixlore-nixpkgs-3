From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable KDE integration in LibreOffice
Date: Thu, 14 Nov 2019 17:06:48 +0000
Message-ID: <73387.c553983950@nixpkgs.nixlore.dev>
In-Reply-To: <73387@nixpkgs.nixlore.dev>
References: <73387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73387#issuecomment-553983950
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is kde4 still in Nixpkgs? If no, then I think it is OK to replace the integration.

I hope that passing some amount of Qt5 libraries as `buildInputs` and some Qt5 build tools as `nativeBuildInputs` and replacing the integration configure flags should be enough. It is OK to do this only in `default.nix`, `still.nix` gets overwritten by default version when Fresh/Still minor versions get incremented upstream (and we package this update)
