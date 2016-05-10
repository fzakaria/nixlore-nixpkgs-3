From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: init at 1.82
Date: Tue, 10 May 2016 09:09:33 +0000
Message-ID: <15338.c218101351@nixpkgs.nixlore.dev>
In-Reply-To: <15338@nixpkgs.nixlore.dev>
References: <15338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15338#issuecomment-218101351
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fail in a sandboxed environment; to fix,

```
buildInputs = [ perl ];
preConfigure = "patchShebangs .";
```

Remove `propagatedBuildInputs`.
