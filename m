From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM shows the nixbld users
Date: Sat, 12 Nov 2016 16:55:39 +0000
Message-ID: <19291.c260133620@nixpkgs.nixlore.dev>
In-Reply-To: <19291@nixpkgs.nixlore.dev>
References: <19291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19291#issuecomment-260133620
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48, I suspect by removing gnome3, you removed accountservice (which enables lightdm to remember what window manager you wanted so not all good).

However, 8a547ae / ff81b74833768d3b5b77f688237d1fdea876e64e should have removed `nixbld` users from account service. Since that commit is in `master` but not in 4e14fd5 (your system version), that's what you were seeing the `nixbld` users.
