From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: django project error
Date: Mon, 22 May 2017 19:01:07 +0000
Message-ID: <3134.c303190423@nixpkgs.nixlore.dev>
In-Reply-To: <3134@nixpkgs.nixlore.dev>
References: <3134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3134#issuecomment-303190423
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - I just noticed this too because I'm working on enabling the tests for the django packages and interestingly enough the tests catch this. Has the behaviour of `buildPythonPackage` changed recently? It appears to perform the wrapping before `postFixup` gets a chance to run at all (leaving `postFixup` to wrap the already-wrapped scripts again :))

```
...
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/lib/python2.7/site-packages/django/bin/django-admin.py'...
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/lib/python2.7/site-packages/django/conf/project_template/manage.py-tpl'...
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/bin/django-admin'...
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/bin/django-admin.py'...
!!! postFixup begins here !!!
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/bin/.django-admin-wrapped'...
wrapping `/nix/store/h3isn4my3kf9q4hxw5h93n4irl3z3qdc-python2.7-Django-1.11.1/bin/.django-admin.py-wrapped'...
!!! postFixup ends here !!!
```

Anyway, I'll investigate a bit and hopefully if I get the django tests going that should prevent this from regressing again.
