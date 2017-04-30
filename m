From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipython: support python2
Date: Sun, 30 Apr 2017 22:11:00 +0000
Message-ID: <25261.c298260713@nixpkgs.nixlore.dev>
In-Reply-To: <25261@nixpkgs.nixlore.dev>
References: <25261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298260713
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case its quite simple; as maintainer I've sent out an e-mail explaining the ipython situation and my intention and I didn't get any feedback.

I have subscribed to the mailing list after reading https://github.com/NixOS/nixpkgs/issues/25234#issuecomment-297252913 so I hope not to miss future announcements.

> If you want to discuss the naming of attributes, see #17625. In python-packages.nix the convention is name_X_X.

I have classified the names in `python-packages.nix` and here, as in `all-packages.nix`, the status quo is to join a single version component without separator and to join multiple version components with an underscore:

Single component:
- **underscore**
amqp_1
click_5
kombu_3
- **adjacent**
beautifulsoup4
boto3
zc_buildout2
deform2
gmpy2
pycurl2
pyparsing1
pyro3
requests2
sqlalchemy8
tqdm4

Multiple components:
- **underscore**
beautifulsoup_4_1_3
dateutil_2_2
dateutil_1_5
dateutil_2_1
pathspec_0_5
django_1_9
django_1_8
django_1_6
lxml_3_5
mccabe_0_5
openpyxl_2_2_0_b1
pymongo_2_9_1
sqlalchemy_1_0
- **adjacent**
zc_buildout221
zc_buildout171
zc_buildout152
- **underscore + adjacent**
billiard_33
- **hyphen**
llfuse-0-41
- **hyphen + adjacent**
boto-230

I believe that my pull request follows the convention, but if you'll say that the attribute(s) and the file(s) should be named otherwise, I'll rename them without asking for justification.
