From: "graham-at-target" <graham-at-target@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 15 Oct 2018 13:34:27 +0000
Message-ID: <48462.c429854345@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-429854345
X-GitHub-Login: graham-at-target
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the expected behavior. The layers, big or small, are prioritized by likelihood they are going to be cache hits.  I recommend changing your maxlayers to something closer to 100, and will be updating the documentation about this.
