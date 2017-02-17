From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Fri, 17 Feb 2017 08:46:14 +0000
Message-ID: <22774.c280590403@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-280590403
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm thanks for the reminder. I am surprised `python.withPackages(ps: [newt])` doesn't function and will look at that later. What you've done now seems okay to me.

There is a downside of adding `python` here: packages that have a runtime dependency on `newt` will now also have `python` in their closure. I suppose programs using `newt` don't use any of the scripts, and thus also not snack/python, right? If that's the case, then what we typically do is split the library in multiple outputs.
