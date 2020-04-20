From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 13:07:13 +0000
Message-ID: <82920.c616540706@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-616540706
X-GitHub-Login: ArdaXi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmilata I don't mind having jicofo as part of the `jitsi-meet` module, but I think that the videobridge at _least_ definitely deserves its own module. It's the one thing that you would definitely want to put on its own in an every day scenario.

I would implement that in the same way as `config.services.jitsi-meet.nginx.enable`, so if `config.services.jitsi-meet.videobridge.enable = true` it would enable `config.services.jitsi-videobridge` and put default settings in it. If that property defaults to true, setting up the single-host is still the same, while also making it easy to do it separately.

I don't really see a use-case for setting up _just_ jicofo on a host, so I'm not sure I'd give that its own module, but I suppose it could be done.
