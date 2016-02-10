From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams service: init
Date: Wed, 10 Feb 2016 10:54:02 +0000
Message-ID: <12912.c182312641@nixpkgs.nixlore.dev>
In-Reply-To: <12912@nixpkgs.nixlore.dev>
References: <12912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12912#issuecomment-182312641
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure about this. This seems like a pretty large wrapper around what is essentially just a one-line call to `openssl dhparam`. If nginx needs DH parameters, wouldn't it be better to do that in the nginx preStart script? It also seems strange to specify nginx configuration outside of `services.nginx`.
