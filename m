From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libusb broken?
Date: Tue, 09 May 2017 12:42:58 +0000
Message-ID: <25642.c300150939@nixpkgs.nixlore.dev>
In-Reply-To: <25642@nixpkgs.nixlore.dev>
References: <25642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25642#issuecomment-300150939
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File with all zeros in the header looks more like store corruption. 
Maybe apply `nix-store --verify --repair --check-contents` to the store path?
