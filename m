From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Fri, 29 Nov 2019 02:24:07 +0000
Message-ID: <73223.c559638241@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-559638241
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I brought the `slices` and `targets` back in, and modified such that if you want a `socket` activated `service` to start right away you can do it per pool by adding this to your configuration: `systemd.services.phpfpm-pool.wantedBy = [ "multi-user.target" ];`

How does it look now?
