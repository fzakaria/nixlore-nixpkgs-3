From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser's Qt version is out of sync
Date: Thu, 16 May 2019 14:56:21 +0000
Message-ID: <61492.c493102642@nixpkgs.nixlore.dev>
In-Reply-To: <61492@nixpkgs.nixlore.dev>
References: <61492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61492#issuecomment-493102642
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must agree with @petabyteboy here. The warning messages are indeed benign and should be ignored when solving this issue. The problem is only with the line marked "CRITICAL" and it is very common issue with Qt in nixpkgs. The workaround I use is to manually install Qt libraries (`qt5.qtbase` should be enough). You can add them to `systemPackages` of your NixOS or use `nix-env` to install them for your user only.
