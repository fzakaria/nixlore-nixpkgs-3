From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redmine service fails to start
Date: Wed, 09 Dec 2015 07:59:34 +0000
Message-ID: <11560.c163144721@nixpkgs.nixlore.dev>
In-Reply-To: <11560@nixpkgs.nixlore.dev>
References: <11560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11560#issuecomment-163144721
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly: `WorkingDirectory=/nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine`

And the pre-start script does this:

```
cd /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/
/nix/store/zlda74jdqrxq1mw4cm7mfcxd4hrg17aa-ruby-2.2.2-p0/bin/rake db:migrate
```

This is the first time "rake" is called in the pre-start script, so I guess that is where it fails.
