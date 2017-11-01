From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] xandikos: init at 0.0.6
Date: Wed, 01 Nov 2017 16:38:13 +0000
Message-ID: <31096.c341162460@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096#issuecomment-341162460
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this derivation builds Xandikos with Python 2:

```
$ head -1 result/bin/.xandikos-wrapped 
#!/nix/store/5xl4sc0fv2gcj0cbnvxja14yl89nk5c6-python-2.7.14/bin/python2.7
```

Not sure what to do just yet. `fastimport` seems to be a test dependency of `dulwich`, so ideally it should not be pulled in...
