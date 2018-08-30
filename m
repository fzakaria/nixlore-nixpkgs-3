From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle "eager NixOS options" differently
Date: Thu, 30 Aug 2018 14:37:38 +0000
Message-ID: <24167.c417342932@nixpkgs.nixlore.dev>
In-Reply-To: <24167@nixpkgs.nixlore.dev>
References: <24167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24167#issuecomment-417342932
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat That won't be enough for cases where we changed e.g. binary caches or network settings, because then we want to first build a partial configuration that sets only the right binary caches/network settings, and then rebuild the whole configuration with those new settings enabled.
