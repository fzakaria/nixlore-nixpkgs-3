From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleai: init at 0.7.11
Date: Mon, 23 May 2016 06:14:26 +0000
Message-ID: <14912.c220895302@nixpkgs.nixlore.dev>
In-Reply-To: <14912@nixpkgs.nixlore.dev>
References: <14912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14912#issuecomment-220895302
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NikolaMandic Good. I checked the log and while it succeeded with building I noticed that no tests were discovered. With Python packages we generally run tests after building the package. Not all packages are distributed with tests though, and `simpleai` is one of them. If that is the case it is preferred to explicitly disable checking. Could you therefore disable tests (`doCheck = false;`) and add this reason (`No tests in archive`). Thanks.
