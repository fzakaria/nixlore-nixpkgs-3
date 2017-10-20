From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system-config-printer can't find urllib3
Date: Fri, 20 Oct 2017 07:38:30 +0000
Message-ID: <30596.c338129961@nixpkgs.nixlore.dev>
In-Reply-To: <30596@nixpkgs.nixlore.dev>
References: <30596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30596#issuecomment-338129961
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason it cannot find `urllib3` is because dependencies of the items in `pythonPath` are not included. That's because the Python setup hook doesn't recurse.
