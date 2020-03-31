From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Tue, 31 Mar 2020 18:20:44 +0000
Message-ID: <61253.c606792616@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-606792616
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. Wait. I think I get it? If a dependency of deeplabcut needs opencv, it will have the wrong version because the override is only in deeplabcut's version.

The correct solution is probably to set the override in the python infrastructures package set override thing.

but...It's still strange, because the None error we're trying to fix happens in deeplabcut, and deeplabcut is the one importing the python cv2 module - so who cares about the other dependencies!???
