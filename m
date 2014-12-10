From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Wed, 10 Dec 2014 10:14:22 +0000
Message-ID: <5277.c66430169@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-66430169
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. This should look better together with systemd's `@`-services, but I can't find any examples of starting several instances of it. Specifically, after defining `systemd.services."uwsgi@"`, how do I start `uwsgi@abc` and `uwsgi@def` (given I have `[ "abc" "def" ]`)? AFAIU, adding `systemd.services."uwsgi@abc"` would make a completely new service instead of using `uwsgi@`.
