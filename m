From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: renew after rebuild and on boot
Date: Sat, 29 Feb 2020 14:18:00 +0000
Message-ID: <81371.c592950005@nixpkgs.nixlore.dev>
In-Reply-To: <81371@nixpkgs.nixlore.dev>
References: <81371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81371#issuecomment-592950005
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me!

Doesn't need to be addressed in this PR, but a related issue is that the certificates aren't force-renewed after relevant certificate settings (like the `ocspMustStaple` I add in #80900) are changed. I'm not sure if there's a good way to achieve that automatically, or if it'd even be desired to, but at least a simple way for the end-user to explicitly force a renewal would be appreciated.
