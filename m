From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Thu, 05 Mar 2020 00:24:42 +0000
Message-ID: <80402.c594960984@nixpkgs.nixlore.dev>
In-Reply-To: <80402@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#issuecomment-594960984
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reworked this to the point that it no longer uses the appimage directly. It does leave a bunch of shared objects in the derivation, that could potentially be replaced by nix dependencies, but that would be a maintenance nightmare because they're not all up to date and there's no guarantee they'll ever be.
