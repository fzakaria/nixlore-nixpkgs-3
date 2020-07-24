From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slow boot due to dhcpcd (tracking issue)
Date: Fri, 24 Jul 2020 09:35:34 +0000
Message-ID: <60900.c663450167@nixpkgs.nixlore.dev>
In-Reply-To: <60900@nixpkgs.nixlore.dev>
References: <60900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60900#issuecomment-663450167
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run `systemd-analyze blame`, dhcpcd.service, is the top service. Same with the plot. 

#64621 (which closed this issue), just changed dhcpcd to be before `network-online` instead of `network` which in the end still means that we have to wait for dhcpcd to start.
