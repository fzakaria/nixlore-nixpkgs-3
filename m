From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/graylog: minor fixes, add test
Date: Tue, 09 Jul 2019 22:13:45 +0000
Message-ID: <64463.c509829695@nixpkgs.nixlore.dev>
In-Reply-To: <64463@nixpkgs.nixlore.dev>
References: <64463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64463#issuecomment-509829695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build systemd-journal2gelf

@grahamc regarding the broken test (https://logs.nix.ci/?key=nixos/nixpkgs.64463&attempt_id=b0ca9079-3d92-4a62-a55c-bb597f39de50): it seems as there's a timeout in systemd while waiting to get graylog started. This is because I hard a hard time getting graylog to connect with elasticsearch in the test which is why I figured that the "until-sleep" hack is the best solution for the test.  As I'm not that familiar with NixOS's build infrastructure: do you have any suggestion on how we should work around these timeouts? In the end it'll always take a long time to get the services started in environments with less power I guess.
