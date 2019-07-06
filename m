From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 18:03:15 +0000
Message-ID: <64384.c508944074@nixpkgs.nixlore.dev>
In-Reply-To: <64384@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#issuecomment-508944074
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Oh apparently `RootDirectory` and `StateDirectory` can not be combined as it will try to add the `StateDirectory` to the immutable `RootDirectory` which will fail. So alas :(   I'm not sure if this is a bug or desired behaviour.~

Edit:
Systemd insists in creating `/usr` in this read-only root directory before `TemporaryFilesystem=/` is bind-mounted. And thus it fails.  I have filed a bug for this here: https://github.com/NixOS/nixpkgs/issues/64392

 Anyhow, the error is nonfatal, and just a warning log message. systemd just continues executing everything just fine.   It's annoying but shouldn't break anything.
