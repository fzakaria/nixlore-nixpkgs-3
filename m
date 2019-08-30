From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Fri, 30 Aug 2019 15:14:28 +0000
Message-ID: <67636.c526639892@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-526639892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlays cover only the package set, not NixOS options. Like @worldofpeace showed, you can import the `nixos/` modules, in that case from the value that `<nixpkgs>` corresponds to. I am of the opinion the package set should really not point to the operating system modules. It should always go the other way around. Packages may provide options, and modules provide options that can pass items to the package functions.
