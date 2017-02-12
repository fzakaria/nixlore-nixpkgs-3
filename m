From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Sun, 12 Feb 2017 03:49:27 +0000
Message-ID: <22634.c279194801@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279194801
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog Admittedly I have little time to give love to my old PR nowadays, so I'm completely okay with you stealing the credit ^_^. One small feature that I'd like to be saved is automatic add of `Before` field, e.g. if I create dhparams for Postfix the service would contain `Before=postfix.service`.

cc @edolstra -- how do you feel about this? With old dhparams cleaning this becomes a bit more than my old PR (not a one-line call now :D) I agree that it still may be strange to have this outside nginx, but OTOH a lot of services (any TLS-supporting server in fact) are in need of the same functionality.
