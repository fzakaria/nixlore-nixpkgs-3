From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting fonts.fontconfig.dpi gives coerse error
Date: Sun, 01 Feb 2015 22:20:46 +0000
Message-ID: <6091.c72387815@nixpkgs.nixlore.dev>
In-Reply-To: <6091@nixpkgs.nixlore.dev>
References: <6091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6091#issuecomment-72387815
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 0fee7a2b214ad80823df547861814bbdc6edab80. The option remains an `int`, we just call `toString` on it before interpolating it into the config files.
