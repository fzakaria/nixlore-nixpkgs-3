From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdirsyncer: 0.8.1 -> 0.9.0
Date: Thu, 18 Feb 2016 20:52:13 +0000
Message-ID: <13098.c185914025@nixpkgs.nixlore.dev>
In-Reply-To: <13098@nixpkgs.nixlore.dev>
References: <13098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13098#issuecomment-185914025
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, if you _really_ insist on running tests during packaging, these are the additional packages used for tests on the Arch package:

```
'python-pytest' 'python-wsgi-intercept' 'radicale' 'python-werkzeug' 'python-pytest-xprocess' 'python-pytest-localserver' 'python-hypothesis'
```

And this is the command used to run the tests:

```
DAV_SERVER=skip REMOTESTORAGE_SERVER=skip python setup.py test
```

I do feel however, that `radicale` may not be necessary the way we're running right now.
