From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mailman-web: prevent error from crashing eval
Date: Tue, 11 Feb 2020 22:48:39 +0000
Message-ID: <79869.c584895450@nixpkgs.nixlore.dev>
In-Reply-To: <79869@nixpkgs.nixlore.dev>
References: <79869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79869#issuecomment-584895450
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not actually sure how this is different than buildPythonPackage:
```
if disabled
then throw "${name} not supported for interpreter ${python.executable}"
else
```
