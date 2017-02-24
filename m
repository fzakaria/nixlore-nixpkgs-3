From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linode-cli: init at 1.4.7
Date: Fri, 24 Feb 2017 18:04:24 +0000
Message-ID: <23080.c282360708@nixpkgs.nixlore.dev>
In-Reply-To: <23080@nixpkgs.nixlore.dev>
References: <23080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23080#issuecomment-282360708
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to wrap the executable, using some variation of
```
nativeBuildInputs = [ makeWrapper ];
# ...
postInstall = ''
   # ...
  wrapProgram $out/bin/foo --prefix PERL5LIB : "$PERL5LIB"
'';
```
