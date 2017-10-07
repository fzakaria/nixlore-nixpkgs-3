From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Sat, 07 Oct 2017 22:11:59 +0000
Message-ID: <30166.c334969181@nixpkgs.nixlore.dev>
In-Reply-To: <30166@nixpkgs.nixlore.dev>
References: <30166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30166#issuecomment-334969181
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I will have a look ASAP, but probably not before the beginning of next week.

I have not looked at this packaging yet, but usually here is what is done for django apps:
- a site is usually composed of multiple [django] applications, each of them having static files stored along with them
- before deploying, all those static files should be collected into one common static folder (usually using `django-manage.py collectstatic`) for the web server to be able to find them. It knows how to load applications since they are python modules available to it, but the static files themselves are expected to be stored all together.

I guess that here either this step is missing or the server does not know where to find the collected files.

See here for some general documentation: https://docs.djangoproject.com/en/1.8/howto/static-files/deployment/

Again, I have not looked at it yet, and have never deployed graphite. This is basically what I will look at first.
