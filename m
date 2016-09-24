From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers
Date: Sat, 24 Sep 2016 19:37:49 +0000
Message-ID: <18822.c249383357@nixpkgs.nixlore.dev>
In-Reply-To: <18822@nixpkgs.nixlore.dev>
References: <18822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18822#issuecomment-249383357
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the first iteration this would mean that admins creating the container with openvpn inside would have to add the option. But it would prevent all other (existing) admins from opening their containers via undesired tun/tap. So this is firstly a security issue for me.

The openvpn module/service in nixos could then detect whether its inside a container (I think boot.isContainer == true) and maybe add the relevant option.

I could also help you with writing the test. Somehow I started liking system tests in NixOS so much I started writing them a lot on my spare time :wink:
