From: "Goorzhel" <Goorzhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Fri, 27 Jan 2023 08:17:04 +0000
Message-ID: <72394.c1406162589@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-1406162589
X-GitHub-Login: Goorzhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in 22.11.

The smartd package does something interesting: if it [sees](https://github.com/NixOS/nixpkgs/blob/def9e420d27c951026d57dc96ce0218c3131f412/nixos/modules/services/monitoring/smartd.nix#L127) `sendmail` available, it activates mail notifications automatically (defaulting to `root` for both From and To).
