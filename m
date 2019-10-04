From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Fri, 04 Oct 2019 13:11:28 +0000
Message-ID: <53416.c538390611@nixpkgs.nixlore.dev>
In-Reply-To: <53416@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#issuecomment-538390611
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I've rebased the fixups. 

I've removed the explicit dependencies on django_2_2 on django-oauth-toolkit and django-auth-ldap. django-auth-ldap is in fact compatible with django 1, and for django-oauth-toolkit I took inspiration on django-raster to check the django version.

I tried to setup tests on channels-redis with the github sources, but they eventually fail, I've kept the code in comments.
