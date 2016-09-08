From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: help weechat find nix's python on darwin
Date: Thu, 08 Sep 2016 09:13:08 +0000
Message-ID: <18421.c245539726@nixpkgs.nixlore.dev>
In-Reply-To: <18421@nixpkgs.nixlore.dev>
References: <18421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18421#issuecomment-245539726
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cmakeFlags` is an array, you're adding two flags in one entry. This _might_ work, but the better solution is to use `optionals isDarwin ["flag1" "flag2"]` (note the `s` on `optionals`)

Could you change your code to use this style? Then it should be ready for merging.
