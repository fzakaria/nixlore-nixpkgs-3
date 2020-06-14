From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mailman refactor
Date: Sun, 14 Jun 2020 09:32:39 +0000
Message-ID: <86177.rc439810112@nixpkgs.nixlore.dev>
In-Reply-To: <86177.rc416505127@nixpkgs.nixlore.dev>
References: <86177@nixpkgs.nixlore.dev> <86177.rc416505127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86177#discussion_r439810112
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -183,7 +205,17 @@ in {
>        (requirePostfixHash [ "config" "local_recipient_maps" ] "postfix_lmtp")

We used to do this, and I changed it for a reason. The user might want to include other things in that list, and the order matters. So we can’t set it automatically.
