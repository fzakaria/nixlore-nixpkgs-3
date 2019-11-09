From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kontact is crashing on startup with message "KSycoca unavailable."
Date: Sat, 09 Nov 2019 14:15:20 +0000
Message-ID: <72681.c552104417@nixpkgs.nixlore.dev>
In-Reply-To: <72681@nixpkgs.nixlore.dev>
References: <72681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72681#issuecomment-552104417
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, if I copy one of the other `ksycoca_de_*` files in the cache directory as the missing name, I can start kontact via konsole. But I still cant start kontact via icon.

This is because it wants a different name, because the environment is different, but there's not really anything to do about that.

Could you please run `nix-store -qR $(nix-build '<nixpkgs>' -A kontact --no-out-link)` and post the results?
