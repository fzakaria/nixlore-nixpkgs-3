From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get navi10 (RX 5700 XT) amdgpu working
Date: Tue, 17 Dec 2019 17:05:41 +0000
Message-ID: <68809.c566655957@nixpkgs.nixlore.dev>
In-Reply-To: <68809@nixpkgs.nixlore.dev>
References: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809#issuecomment-566655957
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RodrigoLeiteF Did you upgrade to `nixos-unstable`? It caused freezes for me too under `nixos-19.09`, since the dependencies were not the right versions yet as mentioned above. Other than that, try not setting `services.xserver.videoDrivers = [ "amdgpu" ];` and just keep using the default, it worked for me that way even under `nixos-19.09`, so I could at least use the system. Other than that, the usual applies, check your journal, even if X11 fails, you should still be able to access a terminal with `ctrl+alt+f2` for example.
