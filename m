From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM GTK greeter doesn't switch to greeter VT
Date: Sun, 05 May 2019 01:08:29 +0000
Message-ID: <60651.c489377721@nixpkgs.nixlore.dev>
In-Reply-To: <60651@nixpkgs.nixlore.dev>
References: <60651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60651#issuecomment-489377721
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Do you have any idea how I should debug this, or who to take issue with?

In https://github.com/the-cavalry/light-locker/issues/114 it described the issue not being present when not using `modesetting` driver with intel hardware or using an older kernel.

@davidak and I could reproduce this issue going away when using `linuxPackages_4_9` or `services.xserver.videoDrivers = [ "intel" ];`.
