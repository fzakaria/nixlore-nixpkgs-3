From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default firewall drops Chromecast packets
Date: Sat, 31 Mar 2018 19:17:12 +0000
Message-ID: <3107.c377716548@nixpkgs.nixlore.dev>
In-Reply-To: <3107@nixpkgs.nixlore.dev>
References: <3107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3107#issuecomment-377716548
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The port range 32768:61000 doesn't work for me anymore.
The following works though: 

       iptables -I INPUT -p udp -m udp -s 192.168.0.0/16 --match multiport --dports 1900,5353 -j ACCEPT 

The ports are listed here: https://productforums.google.com/d/msg/chromecast/G3E2ENn-YZI/s7Xoz6ICCwAJ
