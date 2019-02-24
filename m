From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage: layers should have a consistent order
Date: Sun, 24 Feb 2019 15:59:35 +0000
Message-ID: <53515.c466789326@nixpkgs.nixlore.dev>
In-Reply-To: <53515@nixpkgs.nixlore.dev>
References: <53515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53515#issuecomment-466789326
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@memberbetty: What tool (and version) do you use to upload the images? IIRC, `docker push` will check for dupe layers before loading, but `docker load` won't. Skopeo will check both Daemon and Registry targets, but only in very recent versions (0.1.33 and later, I think).
