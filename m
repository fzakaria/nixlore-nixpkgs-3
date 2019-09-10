From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.connexion
Date: Tue, 10 Sep 2019 14:26:52 +0000
Message-ID: <52580.c529961183@nixpkgs.nixlore.dev>
In-Reply-To: <52580@nixpkgs.nixlore.dev>
References: <52580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52580#issuecomment-529961183
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier, we've actually undergone an API change for python packaging since this change was authored.

We have a setup hook for running pytest
* https://github.com/NixOS/nixpkgs/commit/f7e28bf5d8181926e600a222cb70180519d09726

so wherever a package uses `pytest` you should migrate like this
```
checkInputs = [
  pytestCheckHook # you should drop pytest from checkInputs as well
];

disabledTests = [
  "some_disabled_test_case" # uses -k internally etc.
];
