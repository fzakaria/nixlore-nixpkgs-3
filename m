From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx module: only turn on HTTP2 when SSL is enabled
Date: Thu, 28 Dec 2017 00:29:24 +0000
Message-ID: <33118.c354203884@nixpkgs.nixlore.dev>
In-Reply-To: <33118@nixpkgs.nixlore.dev>
References: <33118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33118#issuecomment-354203884
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hrdinka Thank you very much for finding this.

I've spent the last 2 hours trying to find out why the one rarely-used non-SSL default vhost I have returns garbage.

The HTTP2 spec supports running without SSL, but apparently nginx's implementation doesn't.
