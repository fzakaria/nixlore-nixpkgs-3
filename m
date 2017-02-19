From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a default search path to vulkan-loader
Date: Sun, 19 Feb 2017 20:18:53 +0000
Message-ID: <22990.c280945528@nixpkgs.nixlore.dev>
In-Reply-To: <22990@nixpkgs.nixlore.dev>
References: <22990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22990#issuecomment-280945528
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR's up. Note that this patch only affects behavior when the XDG vars are empty, unset, or inaccessible for security reasons; the XDG vars still solely determine behavior when possible. This isn't exactly the approach you seemed to be advocating in #22284, but AFAICT it addresses the concrete issues effectively; at this point unconditionally adding `mesa.driverLink` to the search path would only represent a decrease in flexibility.
