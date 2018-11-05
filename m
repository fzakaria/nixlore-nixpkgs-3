From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: 6.0.3p1 -> 6.4.0
Date: Mon, 05 Nov 2018 11:59:53 +0000
Message-ID: <48901.c435850185@nixpkgs.nixlore.dev>
In-Reply-To: <48901@nixpkgs.nixlore.dev>
References: <48901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48901#issuecomment-435850185
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin A few questions:
 * Do you have this problem without PKI?
 * Do I guess correctly that the server just exits after this log?
 * Does it have a particular exit status, or is it returning 0? (`echo $?`)
 * Could you add timing information, eg. with `haskellPackages.timestamper`? (disclaimer: never tried it) This “bounce warning after 4h” makes me wonder if it's all happening at startup or some time after
 * Are you sure your network is up before OpenSMTPD starts running and available to it? I seem to remember having seen errors like this (ie. server exiting with no readable error) with 6.0.3p1 when my configuration had a race condition and sometimes OpenSMTPD started before the network (I was listening on a VPN interface), leading to a similar exit-without-error. Maybe some optimization done on OpenSMTPD is triggering a similar race condition in your code, or OpenSMTPD is for some reason unable to open its listening socket?
