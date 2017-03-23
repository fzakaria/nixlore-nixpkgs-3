From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many Travis tests are failing due to xen not working on i686
Date: Thu, 23 Mar 2017 23:38:03 +0000
Message-ID: <23690.c288892575@nixpkgs.nixlore.dev>
In-Reply-To: <23690@nixpkgs.nixlore.dev>
References: <23690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23690#issuecomment-288892575
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, even more precisely, the actual bug here is that nixos modules evaluate `default` even when `defaultText` is given.
But the nixos/xen-oops branch should be an okay temporary fix for now.
