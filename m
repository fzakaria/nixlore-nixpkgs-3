From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add missing options
Date: Thu, 23 Aug 2018 18:09:51 +0000
Message-ID: <44233.c415515616@nixpkgs.nixlore.dev>
In-Reply-To: <44233@nixpkgs.nixlore.dev>
References: <44233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44233#issuecomment-415515616
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those same lines also break 32-bit Nix, because integers are 32 bits signed, so 4294967295 exceeds their maximum value. I'm not sure what to do about that. Do we really need to check the range of those options?
