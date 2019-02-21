From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Thu, 21 Feb 2019 21:31:30 +0000
Message-ID: <55886.c466174893@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-466174893
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, correct.
The dhcpcd resolvconf hook check if resolvconf is installed and, because the command is in the PATH,
it won't fall back to writing /etc/resolv.conf directly but will attempt to execute something like this:

    echo 'nameserver 10.0.1.1' | resolvconf -a wlan0                                                                                                                                                                        
    Failed to get global data: Unit dbus-org.freedesktop.resolve1.service not found.
