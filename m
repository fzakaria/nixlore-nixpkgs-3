From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywinrm: old rev -> 0.1.1
Date: Sun, 29 May 2016 20:43:31 +0000
Message-ID: <15813.c222381627@nixpkgs.nixlore.dev>
In-Reply-To: <15813@nixpkgs.nixlore.dev>
References: <15813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15813#issuecomment-222381627
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elasticdog the failure only occurs with Python 3.5 and during checkPhase and is a common issue (https://github.com/NixOS/nixpkgs/issues/14849). 

Setuptools tries to run tests, and is a bit too eager with it with Python 3.5 and starts loading stuff it shouldn't. What needs to be done is disabling testing (and adding a note that no tests are in the archive). I will merge this anyway since the update is good.
