From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.09 upgrade breaks outbound IPv6 on Linode cloud host
Date: Wed, 23 Oct 2019 13:26:19 +0000
Message-ID: <71273.c545442741@nixpkgs.nixlore.dev>
In-Reply-To: <71273@nixpkgs.nixlore.dev>
References: <71273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71273#issuecomment-545442741
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only recent change about IPv6, I think, is the temporary address policy actually being enforced.
You can turn that off with `networking.interfaces.<ifname>.preferTempAddress = false;` though it may have little or nothing to do with this.
