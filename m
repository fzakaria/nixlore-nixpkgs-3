From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Fri, 23 Sep 2016 08:10:59 +0000
Message-ID: <18822.c249129867@nixpkgs.nixlore.dev>
In-Reply-To: <18822@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#issuecomment-249129867
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

could you please also make the list of allowed devices a configuration thing? I actually don't want all my containers to work with tun/tap devices. Only the single instance that is running openvpn (in the future).

And you might want to write a test for that. There are quite a number of container-networking tests already. You could add one that has one host with two containers, one with tun/tap enable, one without and then check whether access to tun device works or not. Also Maybe the openvpn module could make use of a test that uses two containers instead of two VMs? (Okay, openvpn could actually use a test.)
