From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcurl doesn't support --negotiate
Date: Tue, 07 Apr 2015 21:34:23 +0000
Message-ID: <7248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7248
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to curl a URL secured behind kerberos I get:
```
$ curl -u : --negotiate -I https://www.example.com                      
curl: option --negotiate: the installed libcurl version doesn't support this
curl: try 'curl --help' for more information
```
I asked on on IRC and thoughtpolice reccommended that I file a bug here:
```
14:26 < thoughtpolice> jchee: Looks like the curl expression just isn't built with those options.
14:26 < thoughtpolice> So, it can probably be added pretty easily
14:26 < thoughtpolice> I think.
...
14:28 < thoughtpolice> jchee: looks like our curl is missing LDAP and RTMP support on top of Kerberos.
...
14:28 < thoughtpolice> It should also probably use libidn, too...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7248
