From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 15 Nov 2019 14:07:09 +0000
Message-ID: <73061.c554371545@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-554371545
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin no need to rewite entirely ;-)

I'd suggest to extend the `daemonService` function to conditionally add "samba-nmbd.service" to `after`, if `appName` is `smbd` and nmbd is configured to be enabled. Can you file a PR?
