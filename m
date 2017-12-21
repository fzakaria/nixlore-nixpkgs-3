From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] welle-io: init at 1.0-rc1
Date: Thu, 21 Dec 2017 01:30:07 +0000
Message-ID: <32865.rc158178303@nixpkgs.nixlore.dev>
In-Reply-To: <32865.patch.b0a57e31a588@nixpkgs.nixlore.dev>
References: <32865@nixpkgs.nixlore.dev> <32865.patch.b0a57e31a588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32865#discussion_r158178303
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14909,6 +14909,8 @@ with pkgs;
>  
>    wavrsocvt = callPackage ../applications/misc/audio/wavrsocvt { };
>  
> +  welle-io = qt5.callPackage ../applications/misc/welle-io { };

Please use `libsForQt5.callPackage`. It is different from `qt5.callPackage` , which is not meant for use outside of the definition of Qt.
