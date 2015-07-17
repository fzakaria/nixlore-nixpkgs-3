From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mysteriously inconsistent SSL Cert behavior with different nixpkgs versions / apps for a particular site
Date: Fri, 17 Jul 2015 22:15:33 +0000
Message-ID: <8867.c122432892@nixpkgs.nixlore.dev>
In-Reply-To: <8867@nixpkgs.nixlore.dev>
References: <8867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8867#issuecomment-122432892
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exception is visibly identical to the one I pasted above:
```
urllib.error.URLError: <urlopen error [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:600)>
```
Not sure how I can get more details.

Looks like this error isn't specific to Python: curl also complains about the cert:
```
$ curl https://internal-tuner.pandora.com/                             
curl: (60) SSL certificate problem: unable to get local issuer certificate
More details here: http://curl.haxx.se/docs/sslcerts.html
```
Maybe an issue with cacert? Does chromium not use cacert (I don't see a reference to it in the Chromium nix file)?
