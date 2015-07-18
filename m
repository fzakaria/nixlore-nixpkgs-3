From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mysteriously inconsistent SSL Cert behavior with different nixpkgs versions / apps for a particular site
Date: Sat, 18 Jul 2015 19:00:31 +0000
Message-ID: <8867.c122580523@nixpkgs.nixlore.dev>
In-Reply-To: <8867@nixpkgs.nixlore.dev>
References: <8867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8867#issuecomment-122580523
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further details on trying to access https://internal-tuner.pandora.com/:

@vcunat on staging:
Could access with: curl, firefox
Got cert error with: python

@kmicu on "master~40ish" 
Could access with: nothing
Got cert error with: curl, python, conkeror (firefox), chromium (every app)

@obadz on nixos-unstable (6ad8fab785695d04a6925e8b3464ca7c71a85c3f):
Could access with: firefox, chromium
Got cert error with: curl, python

@lethalman on older unstable:
Could access with: chromium

Everyone could access https://news.google.com/ from all apps.

@vcunat, @kmicu & myself have matching md5sum $SSL_CERT_FILE

[EDITED to fix @vcunat 's observations and clarify]
