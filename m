From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Mon, 26 Dec 2016 19:55:38 +0000
Message-ID: <21417.c269238080@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269238080
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek This client is primarily for dyn.com's DNS service, so members.dyndns.org would be the overwhelmingly common case.

By default that's the server the client contacts. However, the way the module is coded at present leads to including a blank server= line in the configuration file, which makes parsing fail and stops it from working at all.
