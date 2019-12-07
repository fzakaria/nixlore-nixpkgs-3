From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable consult the checksum database on build
Date: Sat, 07 Dec 2019 23:25:45 +0000
Message-ID: <74811.c562895718@nixpkgs.nixlore.dev>
In-Reply-To: <74811@nixpkgs.nixlore.dev>
References: <74811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74811#issuecomment-562895718
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It fails anyway since it tries to hit the network right?

yes, it's because go module-mode tries to access the network to consult the checksum database
>I think the udp refusal is just the sandbox right?

kind of, if fails because the go package is built as a regular derivation which does not allow impurities such as accessing network.

Merging as-is because it's blocking: https://github.com/NixOS/nixpkgs/pull/74798 https://github.com/NixOS/nixpkgs/pull/74150 https://github.com/NixOS/nixpkgs/pull/73613

Thank you @colemickens, and @c00w
